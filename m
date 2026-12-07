Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667373;
	b=YT4jh4NKHWUDTm1/Ggt/v0QeVp1p/pHpAemWeCHiWmDSEEcrfupMQZBZlQ9i/qVIU2TJ
	 C1smBPHIzi4Wg+hKBndeRju6C734DphlsTT8UX7rJQQM3NbKrHTjBQaERAtPEzpugq2JO
	 2dZjI5Lj0GWbdYRqylHbFpCXaOdmHJ+smUYhljApfYMMkBoGumnDh712isL4sJAdyf67T
	 PKRckrJB78WFHs5pNzgPYXcDBY2+0A6wTKwAaWCziF71W7ko7BcoIvb+pYN4PN4Z1qwPa
	 vU+YaXEsV3xnkSG6REjg3SWXUFMOQ3itbL4BNvBDtd8yDaSDWi+iVCOO/ZPTUiycPwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
	b=bkrukqE9oWXRyydti3Dgw4EK0x7bAMFYT+2qB14LqnDPfkZluc9+qbP3tcNEVUG8SNEn
	 X7VJXCem7rxW3mSjMLdhaaOIKtVmZgZoOfcws8HUZ30FI/xaVOalN1oGR2EkkvF0tv1vm
	 oTpQ9rQrgkS71NNUWfSmdFUVZb1q/SkeEzfJH18JMMKFlEUAq0itnXGejffNSPXMxu9Ol
	 t+ZvMfQlK9mOkyYiMbL+ag6rLzoyroCJuLZvcr/7hgZdn00CGfhA1NueycKAk63bKYvVh
	 rSWPDSRymSJbJK14XkOLmyVlJCetE4DQab1wH6MKKa3zR8oook0x0q4AHeAge/3aixQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvcmHkaq;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F149606A335
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 18:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F149606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvcmHkaq
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso6370568eec.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 10:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667372; x=1797272172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
        b=DvcmHkaqjODjHMv0mNX4endHSMxkeFLYfEwiLEtO5K/mN8I7L29QATRox/HTQAerhO
         iUrYPmPYMqdtna9XV6maDYVzPGyTImt330SGArcEU8l59l8wpESZYFoUs/aIFrHIrRW/
         /nJ5t36Jp505lY1W3OwATNb0iHunRcNZ+SCPaRRgwJy/23biHtjqBoBEoz+3eYZvKQcK
         wCmfPqLIIapcN/tGWSZwSYBSbS3u4dbUJOaxNFwfk2ASbU7+4Ad/1dgK+iL82wp8CwZ1
         0XU7R4Qq9YN62vLlgNrAc6y34JvHT+gNF65S4MmPJB0J32v0TVmwf+VWNpDuwTSjYxbt
         Rjyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667372; x=1797272172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
        b=II8ySsYas8sysFHPsIH/gRATx8+9JYCi1IteDjNzezP1PbKpssod2L6Y4xszKEk+Oi
         dwsKee359SmaGESg+SgB2bhWBXenORs/su81mdpgxuZ2RilEgGSEcpWWRtmi43MhM3UW
         l6ewCO9QU5om4/PXvbegUtqkGlDG6128R6ljQVTL4LECzoFKRvTn4lucTjC4KPt6MaFj
         r3Xml0+RNAs7H2wmnp6o4b4FWNYCC88P/lWbhp53wfyVtphclqrPayd/X+kfWY710f05
         AiNPHoK/yIM0glJtrea1684cU6UHqaL8qCRgqBGp2yx0bXqhJ2wcNe652bcd97XlhtAx
         SgKA==
X-Forwarded-Encrypted: i=1; AL+hErExKB9XFCz8ioqGTG5iPH0TGDuofbySt5dGf1rPeui9Cu6tnm0MqFTgAF0xEkZTRr1qNg3WCi91G3AkyzerjDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8St5zqSma9M5mAC0vngiiBNfeaXJsknNZWeAOaKwpm1yFeYOB
	rbS7waHZlvgEBZXglYV9oEkn0qr4bK0cvvdAJ9JNUCC6dlA+lZf/f4eP
X-Gm-Gg: AZFdTZcEk4XVvQ7n7LaU5gNu/0IZh2NoFoRx90yZXTcjoB02FU+pRKUdkBu53YgK/Pw
	PBmviXA5h/aT0S1K6EtslcT0Rg/kGfgPGLOmjN2uV6iP5k2h2BHw/9YCcPGJCvDVJplpXo+8eod
	9IcRywQk6Ugl41gl1fJpoxzmRnL+9i4UggY1cjtsgUIBFrN8JAjWW6vkmNyWoEIu4JmWAtu5lZD
	E2kK/+YtjfuoCxrCw7dtJkuoSfpvg4cDjeb8XwyzfaMZfKKbInGue2XmXSQB1KXNzHwqfI4mYrI
	ZMlkv81Mpr5HKpHi00B+jgPjrvkyAfw2Fp0ixBLrEXDxVV9XCkqBHY2lOpo289GTe6wXSwW5vSu
	KXeLSno7AGTg9LrQjjdkXp/nwjZzprCDANgR1/oFNDzhhuQNO6ZWVXnHUOwAek5b5aNO4W8fIXr
	VT08Ny2P0xDdLXeh71a7HF04MlCLH5gyo2eaaMzzlgGcOOKif81EP2aunJRF7tFPDQd65ph83IL
	Irez+KRM3YQU2mIFH2GRUB5Fo8pkSilhTKrx0RDbvQacisRUZICkhxjvEnYXUWeXhOWlaKRUGts
	O2LzcgWVuWxEM7Jvgac3yZNCVA3rAtiim6LLXtP9xZV8M3pmZDStBI0dH3tRGIe0W7c=
X-Received: by 2002:a05:7301:fe94:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-387521ec3b9mr11497501eec.32.1796667372011;
        Mon, 07 Dec 2026 10:16:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm51612174eec.21.2026.12.07.10.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:16:11 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] Bluetooth: btusb: Use a PM reference during QCA memory dumps
Date: Mon,  7 Dec 2026 10:16:02 -0800
Message-Id: <20261207181602.3668550-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204185017.1687516-1-praneethb2002@gmail.com>
References: <20261204185017.1687516-1-praneethb2002@gmail.com>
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

Please drop this series, both patches. It relies on the kernel-doc of
usb_enable_autosuspend() and usb_disable_autosuspend(), which asks for
the udev device lock. But both only call pm_runtime_allow() and
pm_runtime_forbid(), which do their own locking. Hans de Goede pointed
this out on the related CSR RFC:

https://lore.kernel.org/all/3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org/
