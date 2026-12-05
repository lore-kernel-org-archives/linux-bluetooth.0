Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435989;
	b=GGzrW6sDe0kHZeoBo8Mr1uzgpFcjYB+qczzHuuCQkfML2W8Rb95lyPOqA+AG8OV2FGg7
	 N/BwIhgHBYfiQGhVPrZSKfgnoP9hd7bH7OZvUY3i8t3C24mMCuSHRgo68XHyTRDLmrgPw
	 pIBdbo5exvMYvTSrHpkmQ/yvAn6LkVkc0hkjZ4u6ChUlxz4WGHTfBFbKHHoT97b5wv+gr
	 iLfKAUtu0RL1Zs8MIo5P6atzveDJaXc3V37QYQhfSOojStl3+eP4TeqBcS92a9PNw4HSR
	 RdERej4IWXQ0/1FDjLfOzDa6WMcb1kpT6xR0NcS6C6toQJy0cnypoiy5JTH1tMz+SHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435989;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FTzg8fnhNTqTHGxhQf2891MQigF8Q3mI/gfa23DNiZY=;
	b=jUEMtWjjBz6AxbrMF3vlHIYcxR0iYKTRth/KORTejWjMyxTallfVaiG8Bs0BQoEp62/4
	 wrt1ngKOruZ8FtoyYiyq2IYR8q9B8ZcDsd5vCwxPapN5eu1JemXMM5XYcj3VETqB1ssZ0
	 eo7fCoHAK6mCteNFNgTuRdj1gyb6JrMyiQ6aObYGqsUTwML95GPwXg775h4eOhmEiPMgX
	 JFB5H6uP5mdSIlcMWU7uBzCHxcJo9nyQ8SK/i4hpKVoXk12nWI8B3GLX8JuBLPOGk0Wig
	 aGQv81GMrm2+HpWm09MUfoG5MWm5vRfxn2z9vf/hoJW1xGoLu+n65uuWvSFnHFLsW0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TTHvVDdu;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0B0A606A322;
	Sat,  5 Dec 2026 01:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TTHvVDdu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=FTzg8fnhNT
	qTHGxhQf2891MQigF8Q3mI/gfa23DNiZY=; b=TTHvVDduLD5IlUS6YOMqWezinG
	43kjPERwFsho6teCaMok2mKsHXWq3//anHW47FelMgMleFxFm7Fcmgvr/B6S9xhl
	WTnvqxfOBt2koj+z5v29DesbL1WH4EzrzpPTfGhE4phtv4k8YfjESUcd07s/lbG+
	qhVtgIThX06rwa0L8=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.178.189])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXlTkRcBNrG9wsAQ--.5777S2;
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
Subject: [PATCH 0/2] Bluetooth: qca: add WCN7861 support
Date: Sat,  5 Dec 2026 09:59:43 +0800
Message-ID: <20261205015945.1695359-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAXlTkRcBNrG9wsAQ--.5777S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uw13AF4fKrWfZw48Cr17ZFb_yoW8Gr4kpr
	Z0gFZ3GFykJrW29w1Sya1xAFWrZrsaqFy7CFn0qFyruF95WFyaqry5t3WFqr17CrykJa9x
	WFWUt343GFsYkFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9mb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kI
	c2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_KwCF04k20xvY0x0EwIxGrwCFx2
	IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v2
	6r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67
	AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IY
	s7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr
	0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jnAwxUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARELB2sR+6J5sgAVsh

WCN7861 is a UART-attached Bluetooth controller that speaks the same
protocol as the WCN7850 but ships its own firmware and PMU rails.  Boards
therefore describe it with a dedicated compatible instead of reusing
qcom,wcn7850-bt.

1/2 adds the binding for that compatible, so board devicetrees validate
and the regulator requirements are checked instead of being skipped as
unmatched.  2/2 adds the matching entry to hci_qca and reuses
qca_soc_data_wcn7850; the firmware file names come from the device tree,
so no separate soc_type is needed.

The controller was brought up on a WCN7861 board: hci0 reports UP RUNNING
and btqca downloads both firmware files.  Both patches apply on 7.4-rc5.

Qianhui Xu (2):
  dt-bindings: Bluetooth: add schema for Qualcomm WCN7861
  Bluetooth: hci_qca: add WCN7861

 .../net/bluetooth/qcom,wcn7861-bt.yaml        | 83 +++++++++++++++++++
 drivers/bluetooth/hci_qca.c                   |  1 +
 2 files changed, 84 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml

---
*** AI-assistance disclosure ***
This series was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the checks quoted in the commit messages; the design decisions
and any errors are the author's.

-- 
2.53.0

