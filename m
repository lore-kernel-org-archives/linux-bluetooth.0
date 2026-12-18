Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611102;
	b=qP94zXgtONvo0aLniEcMfgaf3RLT/E6+LamjESY6+Ml7ldRyQlH3e2eKhOI/knVx4dVX
	 hKQl76FI86VK+WCL9f2gxgePizfQQVmwTUfNFD+tuBj3U8s7MhqdEvG/tCYr6yAE4kR7i
	 dE/zqgcuymj1wsiT8fbEC0ZvDAa+3nsjDDPbhorK8Hv1JqPAtjs0SgOZm7rYX3LvqNPoR
	 e2VhHlyJp4ZRNNe7J9vO9fCKNTc5aDB/SorpJDCNWJHHE7wQgd9bUhHRPRccgXBA597rS
	 mDg9oqlWrjRGz2PlOAJbCLF6IgmTWlqreJGOQ7QzZuSpp7Qv4JhCb8paebokzlJ+S1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bq4e5sqaMC/o9gXpXuetXSCn+o52MKztZ2cXURn3V4U=;
	b=2XwXUzioM2TVB7zPgB/Da057kqz5xygw6RzHeDcmM6frOc9vLhsD3JdzK3VgklZUFJuJ
	 CItW1bRbSTB0I0ut2W2Vm4sfq/zJ0pmSKAlPe+TIoLhLqTpuWEalt311hsLk0O1j3VEOu
	 iZlybBeziuKrpKVqb1fLzMceEuSGhGasS41Er50KySvy8xpNnOx57kMe2wC7QjQKgfsFm
	 7W7SYad3asavs2uhjYjHLUC2NyCYu/n54eW9gbW2lAniP5gg1P8YPTwLwqhMRYGNUbXL9
	 jEDlAF8cNH3m9sKx8uWPd3I2hOZYlAz2K4XT46j6W+tlNh7bMHgnOafaPEEXAQLzR1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrXrEraT;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B48F606A682
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 16:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B48F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrXrEraT
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7db1b2b94b7so487549137.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 08:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611096; x=1798215896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bq4e5sqaMC/o9gXpXuetXSCn+o52MKztZ2cXURn3V4U=;
        b=CrXrEraT9NFdLcknKHBl+wx0X8Gr06OPPjOKkWy6M149DeEJIuqlsb9ab9PHibo+bx
         2A4FdAPlTlpIge45O6HW1BXkhbrMl2vkFxTnAk6mhOh6azP44zKM1RTtwUTRpRUjEgS1
         huEQNuFETYKkm7LBnQsUXGofwhoP2HzyjaYFRPWo03lCY8LKyHwvPFGFDZXhfvR3FR0V
         A/mjQpjq+8unPtoYCxHbLkeXWs2gNjP/XEy/xaQCwNaU8+MUO6jOaCzOPigV6K7RrmEq
         IxBXWT9HFtdIW8bPWKi/Q6fbFPR3r2nJfxHwxik8qZ+kFPR9fOpewif0HYDH95ILAe0X
         +X1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611096; x=1798215896;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bq4e5sqaMC/o9gXpXuetXSCn+o52MKztZ2cXURn3V4U=;
        b=YPufnDWUaCXS7+ZtctFR5WCuuBdfy7sAIo6lYBRycQTr3DdY+AUz8/ViAWMI3twtm+
         xbB6EZmmSIstfU2sbSSJllNRRUF/ylDwBKDiq11e5TGennrbBoEIKyoww9iCgFBiw7Ml
         qbBNYICFRI18UavN26GNVE9/N8bd7TtI4Fa2wDjpTlYU3x4FmkZ+oTbQP9/Zyisxl79f
         jA4P0DJfSMTugTOvgzYVOjW8XjRouJm1wcdtFWc+uEFU6GciSrprBsWlgfII0z6OkDoG
         MYeSWkmQP8Qp2geUkafEa8wvgaFR8FNwokplcmBCuhT3/r8YFQh7GGcv+TB4xMbdJf3C
         /FSQ==
X-Gm-Message-State: AB4q+uEnnlkuzDblvLTkLbamWja4pjWQiwiOyCMeTOjIfLvmqwfCHyU9
	GMvjmsmVqObgkO7HzRsrpcEHTCj9zxZAaFQ6t1nyOGleKlYj3jW1kCCM
X-Gm-Gg: AZFdTZf2pvt2e62/Qqi4fRJrmodbiY2MwKGx+MFOrGbh1Z8R06R9QSW3fDtLYUD+/aG
	s+CUrJSdDCA4pxbROPAKlv00J+bxGrHO3qlbQZ9BW+Iz8CktfvQbimNF6keTR3rAihnONtqKrDJ
	XCRmOB/r94B8lPYmg62mA336gz4YGFMAo9yYewzcOda748LSQwiI55UF2woFBsp5e8kgvN+d30P
	MN58IJvqicMdbqh0tR644snx36/oZpaoplecA0gXStT8miXEJWUxwHNZdNthLvue1g7/Gj8NwYB
	4FpbQ921ubQ+Ob9m6RO38j3udnoBqqdWYjbRh1ZCp2PGqEPErZRLLLjRZV7CP/a7JwZ4oq2xTJu
	KMUDlvjIbcgpUXi/GZNTbkbQCSb+Aci0HuRkEAoHzjNF6aS9cHMAbGH48fO4B6V8DNtpxB9iRFE
	skigCT9jarN7fRIRUx4DOprTSNyWZPeaaK0Z6vpuRuFU5uBRNJOU6IncM/+bNGvV6JHz+DEqELe
	I+4BYhdm5WhpFxtdQAYKjiWCG8nnHClQzRR0i2Er1AmkokPcu0+4PWZ4TS4N/JrZv/rPt1tpqxo
	62IgZsl/PyF5V//KgIm3jkzkDkTx8lW1H8dqeNkwsSJJrfF1urcrw+Wm4kZdg3ajJ/RW0oHsFbj
	UDoVES7GQDcsyemUahI7U+Ctryd7B+H0IqY7pytDBAnqr3JAkRQ7e4etmmrrDv1idJp3+u90VWQ
	mv
X-Received: by 2002:a05:6102:374e:b0:7db:58dd:b9cc with SMTP id ada2fe7eead31-7dd6c338ac4mr2471010137.31.1797611095744;
        Fri, 18 Dec 2026 08:24:55 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm3796261137.7.2026.12.18.08.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:24:55 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: davem@davemloft.net,
	kuba@kernel.org
Cc: linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [GIT PULL] bluetooth-next 2026-12-18
Date: Fri, 18 Dec 2026 11:24:47 -0500
Message-ID: <20261218162448.1993124-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following changes since commit 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845:

  Bluetooth: L2CAP: Keep credits from completing security upgrades (2026-12-09 12:11:10 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git tags/for-net-next-2026-12-18

for you to fetch changes up to 0c7c851510a20a7151e0df64861ed380f17e07dc:

  Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for ATS2851 (2026-12-18 11:06:49 -0500)

----------------------------------------------------------------
bluetooth-next pull request for net-next:

core:

 - ISO: Report the QoS of a broadcast from its BIGInfo
 - lib: Map Connection Failed to be Established to ETIMEDOUT

drivers:

 - btintel_pcie: Add TOP silent reset support
 - btusb: Add board IDs 0x0310 and 0x0312 for QCA2066

----------------------------------------------------------------
Ajay KV (1):
      Bluetooth: btintel_pcie: Retry dbgc buffer allocation at minimum size

Chandrashekar Devegowda (2):
      Bluetooth: btintel: Add TOP silent reset hooks
      Bluetooth: btintel_pcie: Add TOP silent reset support

Diego Francio (2):
      Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
      Bluetooth: btusb: Disable LL Privacy on Intel JfP (8087:0aaa)

Guilherme ´Elsa´ Coelho (1):
      Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010

Luiz Augusto von Dentz (7):
      Bluetooth: ISO: Fix BIS receive QoS overwritten by the listener's
      Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo
      Bluetooth: btintel_pcie: Restore the controller after failed PCI resets
      Bluetooth: hci_sync: Preserve errors enabling legacy advertising
      Bluetooth: hci_sync: Cache legacy advertising data after success
      Bluetooth: MGMT: Update the controller on discoverable timeout
      Bluetooth: btintel_pcie: Decide SETUP_DONE under reset_gate_lock

Pavel Shpakovskiy (1):
      Bluetooth: hci_event: keep unrelated replies from waking event waiters

Shawn Shao (1):
      Bluetooth: l2cap: drop empty ECRED continuations

Simon Mikuda (1):
      Bluetooth: lib: Map Connection Failed to be Established to ETIMEDOUT

Timo Könnecke (1):
      Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event

Venkat Yadlapati (1):
      Bluetooth: hci_sync: Check the command support of Read Sync Train Params

Vincent Larkin (1):
      Bluetooth: btusb: Set HCI_QUIRK_BROKEN_LL_PRIVACY for ATS2851

Yaohan Li (2):
      Bluetooth: hci_serdev: serialize receive callbacks with protocol teardown
      Bluetooth: hci_serdev: initialize HCI state before publishing protocol readiness

Yuanfu Xie (1):
      Bluetooth: hci_aml: initialize aml_dev_data earlier in probe

Zheng Shuhao (1):
      Bluetooth: RFCOMM: do not match listener sessions

Zijun Hu (4):
      Bluetooth: hci_conn: Introduce HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
      Bluetooth: btusb: Fix broken HFP over HCI data path for Intel 8087:0a2a
      Bluetooth: btusb: QCA: Add board IDs 0x0310 and 0x0312 for QCA2066

 drivers/bluetooth/btintel.c            |   29 +
 drivers/bluetooth/btintel.h            |    2 +
 drivers/bluetooth/btintel_pcie.c       | 1093 ++++++++++++++++++++++++++++----
 drivers/bluetooth/btintel_pcie.h       |   43 +-
 drivers/bluetooth/btintel_pcie_debug.c |    8 +-
 drivers/bluetooth/btusb_main.c         |   25 +-
 drivers/bluetooth/hci_aml.c            |    4 +-
 drivers/bluetooth/hci_qca.c            |    2 +
 drivers/bluetooth/hci_serdev.c         |   52 +-
 include/net/bluetooth/hci.h            |   20 +
 include/net/bluetooth/hci_core.h       |    4 +-
 net/bluetooth/hci_conn.c               |   10 +-
 net/bluetooth/hci_event.c              |   65 +-
 net/bluetooth/hci_sync.c               |   22 +-
 net/bluetooth/iso.c                    |  122 +++-
 net/bluetooth/l2cap_core.c             |   12 +
 net/bluetooth/lib.c                    |    1 +
 net/bluetooth/mgmt.c                   |    7 +-
 net/bluetooth/rfcomm/core.c            |    3 +
 19 files changed, 1322 insertions(+), 202 deletions(-)
