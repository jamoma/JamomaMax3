// SPDX-License-Identifier: BSD-3-Clause
// SPDX-FileCopyrightText: 2026 The Jamoma Group, http://jamoma.org
//
// js delay_view.js <scripting name of a delay~.view>
//
// A bang outputs what the number boxes of the view show: left on outlet 0, right on outlet 1, the maximum size on outlet 2.

outlets = 3;

function bang() {
    var inner = this.patcher.getnamed(jsarguments[1]).subpatcher();
    outlet(2, inner.getnamed("Right[1]").getvalueof());
    outlet(1, inner.getnamed("Right").getvalueof());
    outlet(0, inner.getnamed("Left").getvalueof());
}
