//
//  EntityEditor.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/23/23.
//

import SwiftUI
import CoreData

/// View that allows to create an entity or to update an entity.
/// NOTE: No saving is done here
struct EntityEditor<T:NSManagedObject & Identifiable>: View{
    
    /// used to call the view from outside so no need for multiple sheets
    public enum editorType:Hashable,Identifiable{
        var id: Self { return self }
        case new, update(T)
    }
    
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.presentationMode) var presentationMode
    
    private var currentEntity:T?
    var isDuplicate:Bool = false
    
    @State private var stringValue:String = ""
    
    //inits
    var textFieldTitle:String = "Noted defined in init"
    var saveButtonTitle:String = "Save"
    var viewTitle:String = "Update"
    
    var body: some View {
        VStack(spacing: 10) {
            Text(viewTitle)
                .font(.title)
            VStack(alignment: .leading, spacing:0){
                TextField(text: $stringValue, prompt: Text(textFieldTitle)) {
                    Text("Title TBD")
                }
                if isDuplicate{
                    Text("Entity already exists, do you want to merge?")
                        .font(.footnote)
                        .foregroundColor(.red)
                }
            }
            
            HStack {
                Button("Cancel", action: dismiss)
                Spacer()
                Button(saveButtonTitle, action:saveOrCreate)
                    .disabled(stringValue.isEmpty)
            }
        }
        .padding(20)
        .frame(width: 250, height: 150)
    }
}

//MARK: - Functions & Actions
extension EntityEditor{
    
    func dismiss(){
        presentationMode.wrappedValue.dismiss()
    }
    
    func saveOrCreate(){
        defer {presentationMode.wrappedValue.dismiss()}
        guard let currentEntity = currentEntity else {
            //Create entity
            let newTag = Tag(context: viewContext)
            newTag.name = stringValue
            return
        }
        currentEntity.setValue(stringValue, forKey: "name")
    }
}


//MARK: - Init
extension EntityEditor{
    /// Initializer restricted on the Init not in the extension.
    init(entity:Author) where T == Author{
        self._stringValue = State(initialValue: entity.unwrappedName)
        self.currentEntity = entity
        self.textFieldTitle = "Enter author"
    }
    
    /// Initializer restricted on the Init not in the extension.
    init(entity:Theme) where T == Theme{
        self._stringValue = State(initialValue: entity.unwrappedName)
        self.currentEntity = entity
        self.textFieldTitle = "Enter topic"
    }
    
    /// Initializer restricted on the Init not in the extension.
    init(entity:Tag) where T == Tag{
        self._stringValue = State(initialValue: entity.unwrappedName)
        self.currentEntity = entity
        self.textFieldTitle = "Enter tag"
    }
    
    /// inits to create a new Tag becasue no imlenentation exists for other types
    init() where T == Tag{
        self.textFieldTitle = "Tag name"
        self.viewTitle = "New Tag"
    }
}

#Preview{
    
    let author = PersistenceController.previewQuotes[0].author!
    return EntityEditor(entity: author)
}

#Preview{
    
    let author = PersistenceController.previewQuotes[0].author!
    return EntityEditor(entity: author)
}
