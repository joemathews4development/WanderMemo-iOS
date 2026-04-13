//
//  FormTextField.swift
//  WanderMemo
//
//  Created by Ben Joe Mathews on 16.03.26.
//

import SwiftUI

/// A reusable text field component styled for forms.
///
/// `FormTextField` wraps a standard `TextField` with consistent padding,
/// background styling, and disabled autocorrection, making it suitable
/// for form inputs across the app.
struct FormTextField: View {
	
	/// The text binding that stores the user input.
	@Binding var text: String
	
	/// The placeholder text displayed when the field is empty.
	var placeholder: String
	
    var body: some View {
        TextField(placeholder, text: $text)
			.autocorrectionDisabled(true)
			.padding()
			.background(Color(.systemGray6))
			.cornerRadius(10)
			.padding([.horizontal, .bottom], 30)
    }
}

#Preview {
	@Previewable @State var sampleText = ""
    return FormTextField(text: .constant(sampleText), placeholder: "Sample Text")
}
