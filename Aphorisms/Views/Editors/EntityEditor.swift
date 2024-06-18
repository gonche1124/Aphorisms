//
//  EntityEditor.swift
//  Aphorisms
//
//  Created by Andres Gonzalez Casabianca on 5/23/23.
//

import SwiftUI
import SwiftData

/// View that allows to create an entity or to update an entity.
struct EntityEditor<T:PersistentModel>: View{
    
    @Environment(\.managedObjectContext) private var viewContext
    //@Environment(\.countMOC) private var viewContext
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.countMOC) private var countContext // used for duplicates
    @EnvironmentObject var importer: Importer
    
    @Binding var entity:T
    
    
    // State variables
    @State private var stringValue:String = ""
    @State private var showMessage:Bool = false
    @State private var infoMessage:String = "bla bla bla"
    
    var body: some View {
        VStack(spacing: 10) {
            Text(entity.persistentModelID.entityName)
                .font(.title)
            VStack(alignment: .leading, spacing:3){
                TextField(text: $stringValue) {
                    Text("Enter value")
                }
                .onChange(of: stringValue, updateStatusMessage)
            
                
                if showMessage{
                    Text(infoMessage)
                        .font(.footnote)
                        .foregroundColor(.yellow)
                        .transition(.opacity)
                        
                }
            }
            .fixedSize(horizontal: false, vertical: true)

            HStack {
                Button("Cancel", action: dismiss)
                Spacer()
                Button(action: saveOrCreate, label: {
                    Text((totDuplicates == 0) ? "Save":"Merge")
                        .foregroundColor((totDuplicates == 0) ? .primary:.yellow)
                })
                .disabled(stringValue.isEmpty)
            }
        }
        .padding(20)
        .frame(minWidth: 250, idealWidth: 250, maxWidth: 400, minHeight: 150, idealHeight: 150, maxHeight: 450, alignment: .center)
    }
}

//MARK: - Functions & Actions
extension EntityEditor{
    
    private var totDuplicates:Int{
        22
#warning("implement")
        //countContext.count(for: T.self, withname: stringValue, except: entity)
    }
    
    /// refreshes the UI depending on the state
    func updateStatusMessage(){
        withAnimation{
            //String is empty
            if stringValue.isEmpty{
                showMessage = true
                infoMessage = "Value cant be empty"
                return
            }
            
            if  totDuplicates == 1 {
                showMessage = true
                infoMessage = "An entity already exists. Do you want to merge the quotes?"
                return
            }
            showMessage = false
        }
    }
    
    
    func dismiss(){
        viewContext.rollback()
        presentationMode.wrappedValue.dismiss()
    }
    
    func saveOrCreate(){
        #warning("Implement")
        //update value
//        entity.setValue(forKey: \.name, to: "stringValue")
//        //entity.setValue(stringValue, forKey: "name")
//        
//        do{
//            try viewContext.save()
//            
//            //merge duplicates and save
//            Task{
//                countContext.perform{
//                    importer.mergeDuplicatesSync(in: countContext)
//                }
//            }
//            
//            
//            presentationMode.wrappedValue.dismiss()
//        }catch{
//            print("error:\(error)")
//        }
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


#warning("Fix Preview")
//#Preview{
//    let author = PersistenceController.previewAuthors[0]
//    return EntityEditor(entity: author)
//}
//
//#Preview{
//    let author = PersistenceController.previewAuthors[0]
//    return EntityEditor(entity: author)
//}
