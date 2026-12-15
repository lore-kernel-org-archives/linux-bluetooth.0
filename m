Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295426;
	b=N/K28cvRETGoWPAoQsridcq8MMX5QqGaF8jEG96fO/8lYrZMFye9LtZnq9Qc85i1ikUW
	 CT6YhsUMxuaYwwmvsN5pekDsKGqc9/fU2ABSJYNJU3J9/2SdQCzGxZ/BHBeZJClYyo7Si
	 8Ii4u6uWvpj/sRIiVoTDUbDNkiJ61xh8q8+rhkTGR86/NSPvRt/4OXv6hWAtf8y8rmNFK
	 2PAcMqLhQqmD0yKbmDQHA5mOhZWZZDTyBtLPdwnHvImamEAsfnVxR7t/AUo0hdhysflTF
	 fNqixgT3HseKwS2nzBGMlmWkv7uCMBwkNgx94bXxJwdZ10NhNb9TEW2Jsz3kYznFY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295426;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zatA7qXkEZs0G9uuPL1M9CerJS6MuE8CJbUlAeW3fsA=;
	b=1wCdC8GQfExQlkj/RtS5DNCo3YWTygNPwuzIolijrqfqunKSyi1oIRrOGshkbNq1ffVn
	 Fo5N8ZiwFTKJbAXbIhFly7cS4/E4fA/WC6kvszt8HIfe/Q/IqAmdL2qdXUCGejoYpjSsu
	 lsA/KU7msLU3tHZdOf4GVXEFqgYHWURnJAptg0ZtHJRD50lYLyYMk7PjpSrJAkguc/Y8j
	 Bmyos5Vr0sgFIPmdO551Vs23BFvBDan5ft3lZeXJaMczBXv70nibzPRfH1medYVIg+Zmf
	 VeVMUMBpEX8tztU1muOaZio5tZUBvbXUEFzhv4nhcfp0x6Ful5YdHPfBuJKZbIlRJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TfSkRqSe;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71CB7606A31D;
	Tue, 15 Dec 2026 00:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TfSkRqSe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=zatA7qXkEZ
	s0G9uuPL1M9CerJS6MuE8CJbUlAeW3fsA=; b=TfSkRqSeH2wZXWBc0UYeCdEcN1
	+HScVfB6lyVGRRTFKd9jtgWt19t0waHIQ7oE39kMS6kMnj1SRM6uaKLmJzDC+CU/
	osamKumZv8DEUWxAt/MriUjOnjp4tCXdVYTy9RI/VWz7Ca4QIqDSkyy0r36tSHrY
	KRkZfIOrbDM6Ac7jA=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.190.185])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAnrEApjSBryNRjAQ--.3903S2;
	Tue, 15 Dec 2026 08:43:26 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
	Rocky Liao <quic_rjliao@quicinc.com>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback
Date: Tue, 15 Dec 2026 08:43:21 +0800
Message-ID: <20261215004321.1557673-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgAnrEApjSBryNRjAQ--.3903S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJr4rZryDuF4DGF48JFyrJFb_yoW5JFy5pF
	4DGFs5urW8Kr12q3y2ya10kFWrX3ykurWUury7t34fZF90gFs2qrWUKwn5XF15CFZ7JFWf
	GFWjqry3tFn5CrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9lb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka
	0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6w1l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU4pBTUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARECB2sgfCUFzQADsM

WCN7861 runs the WCN7850 UART protocol and needs the same regulators, so
boards list it as a fallback pair and the driver needs no new match entry.
firmware-name is mandatory for that pair: without it the driver loads the
WCN7850 default firmware images.

Also require two entries there: the driver reads firmware-name as an array
of two strings and falls back to the WCN7850 rampatch when only one is
given. File names are bare because the driver prepends "qca/" to each one.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../net/bluetooth/qcom,wcn7850-bt.yaml        | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line and checked every claim against the tree; the
design decisions and any errors are the author's.

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml
index 8108ef83e99b9..ad811ed28c4f4 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/net/bluetooth/qcom,wcn7850-bt.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm WCN7850 Bluetooth
+title: Qualcomm WCN7850 and WCN7861 Bluetooth
 
 maintainers:
   - Bartosz Golaszewski <brgl@bgdev.pl>
@@ -13,8 +13,14 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - qcom,wcn7850-bt
+    oneOf:
+      - items:
+          - enum:
+              - qcom,wcn7861-bt
+          - const: qcom,wcn7850-bt
+
+      - enum:
+          - qcom,wcn7850-bt
 
   enable-gpios:
     maxItems: 1
@@ -73,6 +79,17 @@ allOf:
   - $ref: bluetooth-controller.yaml#
   - $ref: qcom,bluetooth-common.yaml
   - $ref: /schemas/serial/serial-peripheral-props.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,wcn7861-bt
+    then:
+      properties:
+        firmware-name:
+          minItems: 2
+      required:
+        - firmware-name
 
 unevaluatedProperties: false
 
@@ -80,8 +97,9 @@ examples:
   - |
     serial {
         bluetooth {
-            compatible = "qcom,wcn7850-bt";
+            compatible = "qcom,wcn7861-bt", "qcom,wcn7850-bt";
 
+            firmware-name = "nvm.bin", "rampatch.bin";
             max-speed = <3200000>;
             vddaon-supply = <&vreg_pmu_aon_0p59>;
             vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-- 
2.53.0

