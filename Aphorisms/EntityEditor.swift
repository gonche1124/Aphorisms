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
    
    @State private var stringValue:String = ""
    
    var textFieldTitle:String = "Noted defined in init"
    var saveButtonTitle:String = "Save"
    var viewTitle:String = "Update"
    
    var body: some View {
        VStack(spacing: 10) {
            Text(viewTitle)
                .font(.title)
            TextField(text: $stringValue, prompt: Text(textFieldTitle)) {
                Text("Title TBD")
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
        self.viewTitle = "New"
    }
}

//MARK: Struct Modifier
struct EntityEditorModifer<T:NSManagedObject & Identifiable>:ViewModifier {
    
    @Binding var present:EntityEditor<T>.editorType?
    
    /// An optional clear handler to perform additional actions when dismissed
    let onDismissHandler: (() -> Void)?
    
    public func body(content:Content)-> some View{
        content
            .sheet(item: $present, onDismiss: onDismissHandler) { detail in
                switch detail{
                case .new:
                    EntityEditor()
                case .update(let currentEntity):
                    if let author = currentEntity as? Author{
                        EntityEditor(entity: author)
                    }
                    else if let topic = currentEntity as? Theme{
                        EntityEditor(entity: topic)
                    }else if let tag = currentEntity as? Tag{
                        EntityEditor(entity: tag)
                    }
                    else{
                        Text("Unkonw")
                    }
                }
            }
//            .sheet(item: $present) { detail in
//                switch detail{
//                case .new:
//                    EntityEditor()
//                case .update(let currentEntity):
//                    if let author = currentEntity as? Author{
//                        EntityEditor(author: author)
//                    }
//                    else if let topic = currentEntity as? Theme{
//                        EntityEditor(topic: topic)
//                    }else if let tag = currentEntity as? Tag{
//                        EntityEditor(tag: tag)
//                    }
//                    else{
//                        Text("Unkonw")
//                    }
//                }
//            }
    }
}

//MARK: _ View for static functionality
extension View{
    /// Author Editor
    func editAuthorItemSheet(present:Binding<EntityEditor<Author>.editorType?>
                       , onDismiss: (() -> Void)? = nil) -> some View{
        modifier(EntityEditorModifer<Author>(present: present, onDismissHandler: onDismiss))
    }
    
    /// Theme Editor
    func editThemeItemSheet(present:Binding<EntityEditor<Theme>.editorType?>
                       , onDismiss: (() -> Void)? = nil) -> some View{
        modifier(EntityEditorModifer<Theme>(present: present, onDismissHandler: onDismiss))
    }
    
    /// Tag Editor
    func editTagItemSheet(present:Binding<EntityEditor<Tag>.editorType?>
                       , onDismiss: (() -> Void)? = nil) -> some View{
        modifier(EntityEditorModifer<Tag>(present: present, onDismissHandler: onDismiss))
    }
}



////MARK: - Preview
//struct EntityEditor_Previews: PreviewProvider {
//    static var previews: some View {
//        EntityEditor<Tag>()
//        // .frame(width: 400)
//    }
//}
