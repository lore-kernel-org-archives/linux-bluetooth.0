Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620955;
	b=nEjI7jGZ03IFnld4s5EKlnAhd9HuSPfNLGGDroAmQn8e9wRsL79YzBFRezS15EkpZi5i
	 pc38Bx0Ymd0muSgAb33At1I39FnIHjrr61yeC/z+mppQR89h3BgUegMkZS3zmQth98h+q
	 Hrs5ajfqIArQaCI7vmQzXk+JPUl8nA2Y65K2fKkff/IUzMYsnFMO58A5PN3beqQ486Ayg
	 QfeL2jjvyY8Qldt8yGRMPxS3prcNP2rq02jp360PsgMaTY0JRGDVDjkK2yIb7/cYTb4tw
	 6w0tbvXG8+8v4q7A706CEHAtnO7xwhm2j49bcsZ6BIUON3u7JMJD4by8uMJ2jL+VgUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620955;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hj6S3iVTgUujRXniWzIaeY1me5ZuDNCYbQ6A1sill6Q=;
	b=t1AsrtzWFzXpmvl7Pe63PEEmAeDcXDKHIuiAnsRsXEkIAKmGCJjdFIY/Qr0LzcL3eENM
	 fz7ODA5RTCOfQaq5d1M9U2kEHZ+huH41l+rwXLgUvJ3epi33si0YZs37G2eO0Uv1IvDTu
	 G/jEVg/QVeNAyHZYD6U5TSujR+LPyMqlK1hy1ekPrGkKH5XU7EZvfJGcHgkdcThI3B2y+
	 G51SVlb35k5tOCGkSqTAJBHrX1Xdbe4LoKv8C7bULzlqjcnJ80ZFCBPRVpiKmqGbx4mOk
	 EzWWLal0FFqRO06fQXlt5sCi2222BXXZZix+rRjnecXC9jHt6/xGKXE2FSP9mVTGzfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=wrkS1HFA;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 320A1606A31F;
	Mon,  7 Dec 2026 05:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=wrkS1HFA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=hj6S3iVTgU
	ujRXniWzIaeY1me5ZuDNCYbQ6A1sill6Q=; b=wrkS1HFA+4+3/MGS3kfWlwfp5g
	rLIXnZcfEOdQ2V0Ix4xSbf5GHIuRkPPnbdr621JvtfY1EHifjt+Glw0zfm+JRPRY
	wnGJWqDMeRqqZmTTew7X+PV0alyZYDDgx6cNXGZCX5kZx2VgYHdbVm41UYFR/wUy
	9xnxxmPxJo/HuxdQA=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDnYziOQhZruNc2AQ--.261S2;
	Mon, 07 Dec 2026 13:22:22 +0800 (CST)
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
Subject: [PATCH v4] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback
Date: Mon,  7 Dec 2026 13:22:22 +0800
Message-ID: <20261207052222.211349-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgDnYziOQhZruNc2AQ--.261S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJr4rZryDuw15AFWDJw4fKrg_yoW8uFy5pF
	ZrGFs5ZrW8KF12q3y7ta10kF43XrWkurWj9ry7J34SvF98Wan2qay5Kwn5JF18CFZ7KFWf
	GFWjqry3tF1rC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa
	73UjIFyTuYvjxU2UDGUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREOB2sV8CM9UwANsX

WCN7861 runs the WCN7850 UART protocol and needs the same regulators, so
boards list it as a fallback pair and the driver needs no new match entry.
firmware-name is mandatory for that pair: without it the driver would pick
the WCN7850 default images qca/hmtbtfw%02x.tlv and qca/hmtnv%02x.bin.

dt_binding_check passes on qcom,wcn7850-bt.yaml, and the pairing shows up
in the example.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 .../net/bluetooth/qcom,wcn7850-bt.yaml        | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml
index 8108ef8..2147ef2 100644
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
@@ -73,6 +79,14 @@ allOf:
   - $ref: bluetooth-controller.yaml#
   - $ref: qcom,bluetooth-common.yaml
   - $ref: /schemas/serial/serial-peripheral-props.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,wcn7861-bt
+    then:
+      required:
+        - firmware-name
 
 unevaluatedProperties: false
 
@@ -80,8 +94,9 @@ examples:
   - |
     serial {
         bluetooth {
-            compatible = "qcom,wcn7850-bt";
+            compatible = "qcom,wcn7861-bt", "qcom,wcn7850-bt";
 
+            firmware-name = "qca/nvm.bin", "qca/rampatch.bin";
             max-speed = <3200000>;
             vddaon-supply = <&vreg_pmu_aon_0p59>;
             vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
-- 
2.53.0

