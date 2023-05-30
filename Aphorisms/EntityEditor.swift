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
struct EntityEditor<T:NSManagedObject>: View where T: Identifiable {
    
    /// used to call the view from outside so no need for multiple sheets
    public enum editorType:Hashable,Identifiable{
        var id: Self { return self }
        case new, update(T)
    }
    
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.presentationMode) var presentationMode
    
    private var currentEntity:T?
    
    @State private var stringValue:String = ""
    
    var textFieldTitle:String = ""
    var saveButtonTitle:String = "Save"
    var viewTitle:String = "Update"
    
    var body: some View {
        VStack(spacing: 10) {
            Text(viewTitle)
                .font(.title)
            TextField(text: $stringValue, prompt: Text(textFieldTitle)) {
                Text("Title")
            }
            HStack {
                Button("Cancel", action: dismiss)
                Spacer()
                Button(saveButtonTitle, action:saveOrCreate)
                    .disabled(stringValue.isEmpty)
            }
        }
        .padding(20)
        //.frame(width: 300, height: 200)
        .frame(width: 250, height: 150)
        
    }
}



//MARK: - Init
extension EntityEditor where T==Author{
    
    /// Inits from a current Author.
    init(author:Author){
        self._stringValue = State(initialValue: author.unwrappedName)
        self.currentEntity = author
        self.textFieldTitle = "Enter author"
    }
}

extension EntityEditor where T == Theme {
    
    /// Inits from a current Author.
    init(topic:Theme){
        self._stringValue = State(initialValue: topic.unwrappedName)
        self.currentEntity = topic
        self.textFieldTitle = "Enter theme"
    }
}

extension EntityEditor where T == Tag {
    
    /// Inits from a current Author.
    init(tag:Tag){
        self._stringValue = State(initialValue: tag.unwrappedName)
        self.currentEntity = tag
        self.textFieldTitle = "Tag name"
        self.saveButtonTitle = "Update"
    }
    
    /// inits to create a new Tag
    init(){
        self.textFieldTitle = "Tag name"
        self.viewTitle = "New"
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
        //currentEntity.setValue(stringValue, forKeyPath: \T.name)
    }
}

//MARK: - Preview
struct EntityEditor_Previews: PreviewProvider {
    static var previews: some View {
        EntityEditor<Tag>()
        // .frame(width: 400)
    }
}
