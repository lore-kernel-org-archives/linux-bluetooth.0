Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446855;
	b=d7HtBjeDCqT/eFqY4QVehAyE3vf3+5YLEOzv69uM3nnpmoJRD0ZvM9lzMHDlT+iyFw/h
	 hCYgsxyKfQibC02T4tiIn3nHCVVjmcla4O6N8UPPAJd5adKBHrthQUh2ilRACTGFQakVu
	 pZfDDn+0u8vkM17T6NBO5e6Go6Z/hshIHMOxS8urRyoEYpRcpzXp1pakm8o/qmlcFBl+l
	 2dKmrdYQrhXvcEpQtS2xcZG2tdCa/zMoR1EA1/wL7zTsllpWtFc0Tw9M9cwCLcceVUgPO
	 dy34W3gsBP+0ixwlzIxk+PRn6RJQ5yTcCIFxfPesCg/h3KGSRRn5Oh41ctYTQehI7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446855;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KzMiwzZ+lpN2feXGf96BDnjMcUh5aah9cLRtHlFpFsU=;
	b=QEEclCTXz9odVJaYtZB7l779L+GOMJNSCUgLoXLPEGfBw7hQfFQsT2hiuV/pYb6AVJ+x
	 O4i/GBk2h+PTt2QnIl4hczMLYiULIlNAbTwGXDdtjd0qZzMGkkx/mkNDXpHGF4DvOznGg
	 DrYdnOsAB/LXLT3jcfpd1c4kdesSd+qpsObCfyTLdfv6uJEMTMxm3T4lj5CBkbH6YETw2
	 6D9Dob7pFftS0HjtBUHm3IPtBPpNEe7sSLAFU8KzTjdNfvE10RWM+vHszwvQBKrNJjT0a
	 /t9k4MJgK4LToldO6vryzBH+/QsBl62NfV0rO2DN2eu8/xkjxWQn+20ImCyURULIn5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=opqcR41X;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAF72606A32F;
	Sat,  5 Dec 2026 05:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF72606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=opqcR41X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=KzMiwzZ+lpN2feXGf96BDnjMcUh5aah9cL
	RtHlFpFsU=; b=opqcR41XhnhZiXRdowG2yBf8uXsME7TEkRXSNUO5mOyQtGCy1k
	Q2osxz1CFlEvWzJISHMsYCb0vLly+XPD2zU0opsh8RmEXGkq2Ej2hd5K/5Mc4J0V
	vvVureeZFfUht6FxwQ+gpFdhZ9nKeGZywpjPkUBNBJOn65G/ShwquL2Io=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.178.189])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn8kaAmhNr9G4tAQ--.2324S3;
	Sat, 05 Dec 2026 13:00:49 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: bluetooth: qcom,wcn7861-bt: add binding
Date: Sat,  5 Dec 2026 13:00:47 +0800
Message-ID: <20261205050048.2994538-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205050048.2994538-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261205050048.2994538-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:3pYKCgBn8kaAmhNr9G4tAQ--.2324S3
X-Coremail-Antispam: 1UD129KBjvJXoWxGF1xWw4DGr1kuF1UKr17KFg_yoW5Zr1rp3
	y5GFsxuF4FqF1xXw42q3W8Cw4fWr4kuryxCry8X34fJ3Z5Ka9aqrWak3WrAFy5AFn7Ja1S
	vFWDXry3Kwn5C3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmqb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I
	8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCF
	s4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x
	0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC
	6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWw
	C2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_
	JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJV
	WUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIY
	CTnIWIevJa73UjIFyTuYvjxU4YhFDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARELB2sR+6J5sgAgsU

WCN7861 is wired as a serial device and speaks the same UART protocol as
the WCN7850, but it ships its own firmware images, so boards carry a
dedicated compatible rather than falling back to qcom,wcn7850-bt.  Without
a schema, devicetrees using that compatible fail validation with "failed
to match any schema", and the regulator requirements go unchecked.

The example uses max-speed = <3200000>, which qca_get_baudrate_value()
maps to QCA_BAUDRATE_3200000; an unsupported value such as 8000000 falls
through to its default and programs the controller at 115200.

make dt_binding_check DT_SCHEMA_FILES=qcom,wcn7861-bt.yaml passes.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../net/bluetooth/qcom,wcn7861-bt.yaml        | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml
new file mode 100644
index 0000000000000..cf88a5646b330
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/bluetooth/qcom,wcn7861-bt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm WCN7861 Bluetooth
+
+maintainers:
+  - Bartosz Golaszewski <brgl@bgdev.pl>
+  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
+  - Rocky Liao <quic_rjliao@quicinc.com>
+
+properties:
+  compatible:
+    const: qcom,wcn7861-bt
+
+  vddaon-supply:
+    description: VDD_AON supply regulator handle
+
+  vddrfa0p8-supply:
+    description: VDD_RFA_0P8 supply regulator handle
+
+  vddrfa1p2-supply:
+    description: VDD_RFA_1P2 supply regulator handle
+
+  vddrfa1p8-supply:
+    description: VDD_RFA_1P8 supply regulator handle
+
+  vddrfacmn-supply:
+    description: VDD_RFA_CMN supply regulator handle
+
+  vddwlcx-supply:
+    description: VDD_WLCX supply regulator handle
+
+  vddwlmx-supply:
+    description: VDD_WLMX supply regulator handle
+
+required:
+  - compatible
+  - vddrfacmn-supply
+  - vddaon-supply
+  - vddwlcx-supply
+  - vddwlmx-supply
+  - vddrfa0p8-supply
+  - vddrfa1p2-supply
+  - vddrfa1p8-supply
+
+allOf:
+  - $ref: bluetooth-controller.yaml#
+  - $ref: qcom,bluetooth-common.yaml
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+        bluetooth {
+            compatible = "qcom,wcn7861-bt";
+
+            firmware-name = "brhbtnv20.bin", "brhbtfw20.tlv";
+            max-speed = <3200000>;
+            vddaon-supply = <&vreg_pmu_aon_0p59>;
+            vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
+            vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
+            vddrfa1p8-supply = <&vreg_pmu_rfa_1p8>;
+            vddrfacmn-supply = <&vreg_pmu_rfa_cmn>;
+            vddwlcx-supply = <&vreg_pmu_wlcx_0p8>;
+            vddwlmx-supply = <&vreg_pmu_wlmx_0p85>;
+        };
+    };
-- 
2.53.0

