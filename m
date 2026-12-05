Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446855;
	b=EfBSU3ElHsjn3Og5S4S2xOusdjUGp+KCBx3qSjDwAZc9o5zPiggdfwdW5zAz9ev3ecgS
	 ehFAVH0+NzIXaQBmiww3PBoKqzSW09S2IfuVWayK85Mews4VayF+pdUtBQtao30y7EcmA
	 F34pbj6M+TiDcDGsEIGc6E9iUByfY7HWtBaLtPyqq3dPb9T7SU3UCbpQj+Z2i+8vukpC9
	 u4/BABLNHqCYTKGQ5OrCKJ099UhvAjNg9i0x5UGpbVWef6DOhZynGsrDCSwDg2i6/r6xM
	 CIQ/y6GchBbcW+EOzL4+suv6hbwRKUR0P/1iIdoU4oOSmGhpi52PjQc4R8zAz3UlW3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446855;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sZhlx3VwcHmljwH0DBqFgbWbXLI3Bh6yIt3P91DL6F8=;
	b=Msgka6JHNcaJisd7GqgPJWRNUhLMJZu9iP2H7B0+oV85p0NWhACmExiuMgrh1h0735bf
	 4liMIO5/sEsvww+1SBYac3jeK9mC0fKlXUug4ddLxBWKF+ZYHp4vBzIWbANkb4aXZ5KdH
	 5lEPNbbqWB98Kgn4Bd3ZnFimjMcSbpvy3LcYJb/zU5oPVbu0YyTZ0BD6Erw2rCPjqMxzF
	 Pjfj/iagO3sJrxCPlx/7KGrC/PQERVo2d8N6Rg+gGgiFr5q0fDrhyUikpDNVGNgKKo0gX
	 PDbrbsznJ/6TlPTBXDxTqHIQjbLkxf/wtWrm8pOUqKapDj/643q8va3pyLoliRac1Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=xHtvvixj;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BADFC606A32D;
	Sat,  5 Dec 2026 05:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADFC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=xHtvvixj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=sZhlx3VwcHmljwH0DBqFgbWbXLI3Bh6yIt
	3P91DL6F8=; b=xHtvvixjpB54t0iMPMhYYESJ2TzVekMNZShdG728ym5nc4ogy7
	jen9jMuBMKyOJBP3UXq2QidevBTYQtUzm3KdUxc3ezUwDDAirhZRx964jS5acJy+
	xfmBJCKARGwFQKhqerE78ELTjhxKXabFzJOS2azQPxGJT9K4U0YrQALM0=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.178.189])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn8kaAmhNr9G4tAQ--.2324S4;
	Sat, 05 Dec 2026 13:00:50 +0800 (CST)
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
Subject: [PATCH v2 2/2] Bluetooth: hci_qca: add WCN7861
Date: Sat,  5 Dec 2026 13:00:48 +0800
Message-ID: <20261205050048.2994538-3-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgBn8kaAmhNr9G4tAQ--.2324S4
X-Coremail-Antispam: 1UD129KBjvJXoW7Aw18WrW8Xw1fKw48GFyUWrg_yoW8JFWxpF
	ZrXFW5ZFyvgF1YyF4DZ3yIvFW8Zr1a9rWjkw1DA3s8Ar95GFZa9a4rK34SkF1UurWrWF4a
	yF98XryfXFn0grDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmvb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j
	6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr
	0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUv
	cSsGvfC2KfnxnUUI43ZEXa7IU0-o7tUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARELB2sR+6J5sgAhsV

WCN7861 is a UART-attached controller that uses the same setup and
firmware download sequence as the WCN7850.  It ships its own firmware
images and PMU rails, so boards describe it with a dedicated compatible;
without a match entry the serdev driver never probes and the controller
stays unconfigured.

Reuse qca_soc_data_wcn7850 for it.  The firmware files are taken from the
firmware-name property in the device tree, which boards already provide,
so no new soc_type is required here.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/bluetooth/hci_qca.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index 158f294c18902..2482d9026bc4e 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2830,6 +2830,7 @@ static const struct of_device_id qca_bluetooth_of_match[] = {
 	{ .compatible = "qcom,wcn6750-bt", .data = &qca_soc_data_wcn6750},
 	{ .compatible = "qcom,wcn6855-bt", .data = &qca_soc_data_wcn6855},
 	{ .compatible = "qcom,wcn7850-bt", .data = &qca_soc_data_wcn7850},
+	{ .compatible = "qcom,wcn7861-bt", .data = &qca_soc_data_wcn7850},
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qca_bluetooth_of_match);
-- 
2.53.0

