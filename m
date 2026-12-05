Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435990;
	b=oRHCgFG0AeadhMSkrTjfhFNiswV8KmvQTMgKzwKhSy+ygJuJKudrJ+6/IhcaJ34SfkWO
	 R3v+foMqccmgDaeIG/nYQzOEFO5hkR2vpQNAJo9YrEzvi85UoaWfhdYCqF6m6u9YGDot7
	 e/XuRur5IqLuEiQfRoO7kC/Z1FNU8wKEhe5OHLsYB0WTrjvi4OKRVTZT0snaK3Wc2pyfL
	 2s2wUiidtn5hpOM8+QJwskKYg2xYRLMXDkgsQjxqtRavVCbHDC4WWKjigt1RabH+Jzc10
	 Y2MxtN9PFPzxEBpdnLmNtRS2zSYAwrpfcBDv76+V+LtW8wZaFSKxWxDNf8svoQ48SbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435990;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OAtY7WFje3/57wcJH6frCbzGuEthwkWQwzLYttwzmwU=;
	b=2svxrWrOaOdFTilkVhu5vX0K1zN8VbMclGfnnNfTdW5ppz1fm2db51gRgQvoDcoCum1s
	 FT7T8PC92wgcdDBDtHqm9cK8Ouc22PYn1zmF2FUM7X70GhMy3HejFu90q8BDFLNxFgxAK
	 zNaN5lJTHINlKut2BG54pzLWrPjH4WUfSAPncbnW8jsddeqj7Kemm4gmsDmv/XeGkwtlW
	 /n6y5zlvgUf6Fs0FpeKyv28ozoLwmPbwYvftRIYgwOipbJp/+TaSMUppfeXQl031bVlPj
	 IxjKS3TCZu7uk8+yAIUasiG5idK0E64M6vEv00+gMsGO5wNlV2SAPv+taUI0/ZWHifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lrh9HFXg;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 407A4606A32C;
	Sat,  5 Dec 2026 01:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lrh9HFXg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=OAtY7WFje3/57wcJH6frCbzGuEthwkWQwz
	LYttwzmwU=; b=lrh9HFXgQ66vsW0iO5swrz3MFEk1/LIitY7dvpYl1eyMo96xgi
	QrmzTGMf5wIb836l1UG3/TvUrUa17qFeBQVFwGmOZ3IFZE4UktFFoP2I8SBDmTj0
	+/GiQPppz6QhYKBKtxP+gF+aXJPFO9+BtPTOXBzNFHEtkRu58hMNrK+h4=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.178.189])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXlTkRcBNrG9wsAQ--.5777S3;
	Sat, 05 Dec 2026 09:59:46 +0800 (CST)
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
Subject: [PATCH 1/2] dt-bindings: Bluetooth: add schema for Qualcomm WCN7861
Date: Sat,  5 Dec 2026 09:59:44 +0800
Message-ID: <20261205015945.1695359-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205015945.1695359-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261205015945.1695359-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAXlTkRcBNrG9wsAQ--.5777S3
X-Coremail-Antispam: 1UD129KBjvJXoWxWF1UJr4rXrW3KryrXw1fJFb_yoW5uF1xp3
	y5GwsxuF40qF1xX3y7Zw10kr13Wr4kuryfCry8X34fJ3Z5Ka9aqrWayw1rAFy5AF97Ja1S
	kFZrZry3KwnYk3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmvb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzV
	Aqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S
	6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7Mx
	kF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVWkMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j
	6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr
	0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUv
	cSsGvfC2KfnxnUUI43ZEXa7IU8BWlDUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARELB2sR+6J5sgAWsi

WCN7861 is wired as a serial device and speaks the same UART protocol as
the WCN7850, but it ships its own firmware images, so board files carry
a dedicated compatible rather than falling back to qcom,wcn7850-bt.
Without a schema, devicetrees using that compatible fail validation with
"failed to match any schema" and the regulator requirements go unchecked.

make dt_binding_check DT_SCHEMA_FILES=qcom,wcn7861-bt.yaml passes.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../net/bluetooth/qcom,wcn7861-bt.yaml        | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml
new file mode 100644
index 0000000000000..814b1ad945fd0
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml
@@ -0,0 +1,83 @@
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
+description:
+  The WCN7861 speaks the same UART protocol as the WCN7850, but it is a
+  distinct chip with its own firmware images, so it carries its own
+  compatible and its own schema instead of reusing qcom,wcn7850-bt.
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
+  firmware-name:
+    minItems: 1
+    items:
+      - description: specify the name of nvm firmware to load
+      - description: specify the name of rampatch firmware to load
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
+            max-speed = <8000000>;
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

