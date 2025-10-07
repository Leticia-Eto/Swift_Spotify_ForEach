//
//  GridExample.swift
//  forEachLeticia
//
//  Created by COTEMIG on 07/10/25.
//

import SwiftUI

struct GridExample: View {
    var body: some View {
        Grid{
            Text("IOS 13+ ")
            Text("LazyVGrid ")
            LazyVGrid(columns: [GridItem(),GridItem()]){
                Rectangle().frame(width: 150,height:50)
                Rectangle().frame(width: 150,height:50)
            }
            Text("LazyHGrid")
            LazyHGrid(rows: [GridItem(),GridItem()]){
                Rectangle().frame(width: 150,height:50)
                Rectangle().frame(width: 150,height:50)
                
            }
        }
        Grid{
            Text("IOS 16+ ")
            Divider()
            GridRow{
                Rectangle().frame(width: 150,height:50)
                Rectangle().frame(width: 150,height:50)
            }
            GridRow{
                Rectangle().frame(width: 150,height:50)
                Rectangle().frame(width: 150,height:50)
            }
            GridRow{
                Rectangle().frame(width: 150,height:50)
                Rectangle().frame(width: 150,height:50)
            }
        }
    }
}

struct GridExample_Previews: PreviewProvider {
    static var previews: some View {
        GridExample()
    }
}
