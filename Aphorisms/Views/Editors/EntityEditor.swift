//
//  EntityEditor.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/23/23.
//

import SwiftUI
import CoreData

/// View that allows to create an entity or to update an entity.
struct EntityEditor<T:NSManagedObject & Identifiable>: View{
    
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.presentationMode) var presentationMode
    
    @ObservedObject var entity:T
    
    var showMessage:Bool = false
    
    @State private var stringValue:String = ""
    
    var saveButtonTitle:String = "Save"
    var viewTitle:String = "Update"
    var infoMessage:String = ""
    
    var body: some View {
        VStack(spacing: 10) {
            Text(viewTitle)
                .font(.title)
            VStack(alignment: .leading, spacing:0){
                TextField(text: $stringValue) {
                    Text("Title TBD")
                }
                if showMessage{
                    Text(infoMessage)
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
        viewContext.rollback()
        presentationMode.wrappedValue.dismiss()
    }
    
    func saveOrCreate(){
        entity.setValue(stringValue, forKey: "name")
        do{
            try viewContext.save()
            presentationMode.wrappedValue.dismiss()
        }catch{
            print("error:\(error)")
        }
    }
}


//MARK: - Init
extension EntityEditor{
    /// Initializer restricted on the Init not in the extension.
    init(entity:Author) where T == Author{
        self.entity = entity
        self._stringValue = State(initialValue: entity.unwrappedName)
    }
    
    /// Initializer restricted on the Init not in the extension.
    init(entity:Theme) where T == Theme{
        self.entity = entity
        self._stringValue = State(initialValue: entity.unwrappedName)
    }
    
    /// Initializer restricted on the Init not in the extension.
    init(entity:Tag) where T == Tag{
        self.entity = entity
        self._stringValue = State(initialValue: entity.unwrappedName)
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
