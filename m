Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726102;
	b=qiGd8uNhddMdv4mKNWEOC4tdmI9ci6cRcPHbqslitOWejTHu3PyRvNdNjdPKWfjrQVRs
	 vlcvwD6MTUCe+I+3QZVoIu6kN/S0lnriu7QO5VuDEV3lo4MFc/w3pdTn1UZHQt8GCdrK6
	 NB8s1Hw5vHH4LWZKusQDXkzQ9aBu0lYRFlNe0PeAeeAQ7JpfV3vUFBVOC73zUTptyzg51
	 j6becqYgUK4hfIOWEXczQZBuvxJVsJ1ti1zkAcZ0xjx4hfgMcHZWZqYMyd8eUTyqlMSYQ
	 Nlz2N2jrvH7StE/VOPZwd+HSivyD5eqxX33YqIFpdWHhrZ9W/EdGQlkwSrQZKJFwmhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726102;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LXNUCB7clvEW7e37xghaCITXSqyByiKxt33Ka1AaRbk=;
	b=IYBFRm2kkhOEz6XcKHVcvMqXY5VqGLpw/vtsgTUdQFPhpkELm+yrAINRnCAcr0q7ZVeh
	 JfKG/kxohZIuXamHRcUJNBVwFbaN3KgyZ2uJ4TnFbNaScRW+kBzoH8vGgiWmFxioSDARU
	 RJpgIR0+Xu7g28bHhDPAStBWUUI2Vc/i9V4h3X3HoeovlenFssudRtVpOTp8kFflvcKI3
	 c2Z/XktuJKpIkBlvEouDA8eq2FIrPaTlqOLNE/m894ORh1lv2u2TbMC2N6tBqWUD/Xwm1
	 vy/N2MHbyFvQ8WoRkV1ifK6j+iDfK8OTSRBraksZuDIxiaH2n+XNmCQy8EBBHUppTEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=WyW5r4fP;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8684F606A32D;
	Tue,  8 Dec 2026 10:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8684F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=WyW5r4fP
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B8AYpK721798086, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796726091; bh=LXNUCB7clvEW7e37xghaCITXSqyByiKxt33Ka1AaRbk=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=WyW5r4fPQ4LohpsnP9YP/P/O1m9+9xrvrktuFTI9S88ODb2fCskBs3GPFN9wP/S1F
	 rVzNs9YM7VkRTkHknW8uaPU1KagQtVlOablEb/bbi4ow/oO4/GrSGQYXuC8/lmIvIJ
	 GIhq42jcqmIhi667V0RVIHKFxApwD8gnT+gsYIbWoIcFaXP5SbvC2T7uZn+cbk7fgc
	 4sON3lnC3J8g4V3kIPSfO81ysQAZ3S+9bmW14FgPpUhF5hKNTZzBW59H/b3jWsWa9C
	 Zy26Or9DmdJ1AaG3UqyCk/+SDHv2ZtjthliW2ToRI/6Cf9RFWBMqum9AKgTyKbZyqH
	 4vlzphvyZAYTg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B8AYpK721798086
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 8 Dec 2026 18:34:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 18:34:52 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 18:34:51 +0800
Received: from localhost.localhost (172.24.54.48) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 8 Dec 2026 18:34:51 +0800
From: Hilda Wu <hildawu@realtek.com>
To: <marcel@holtmann.org>
CC: <luiz.dentz@gmail.com>, <linux-bluetooth@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <alex_lu@realsil.com.cn>,
	<jason_mao@realsil.com.cn>, <zoey_zhou@realsil.com.cn>,
	<max.chou@realtek.com>, <kidman@realtek.com>
Subject: [PATCH v12 0/2] Bluetooth: btrtl: Add firmware format v3 support and RTL8922D
Date: Tue, 8 Dec 2026 18:34:49 +0800
Message-ID: <20261208103451.2650992-1-hildawu@realtek.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

This series adds support for the new Realtek firmware format v3 and for
the first controller that uses it, the RTL8922D.

Format v3 replaces the flat epatch container with a section/subsection
layout that can carry several independently configurable images, selected
by key id and IC cut, each with its own register fixups and optional
per-image config file.  Patch 1 adds the parser and the downloader.  The
new code lives in btrtl_enh.c, which is linked into the same module as
btrtl_main.c, so the lifetime of the parsed image list follows the existing
btrtl_device_info and no extra module or symbol_get() dependency is
introduced.  Support for the existing v1 and v2 firmware is unchanged.

Patch 2 adds the RTL8922D id table entry, the matching quirks and the
MODULE_FIRMWARE() entries.  The firmware binary will be submitted to the
linux-firmware project separately.

Both patches are needed for a working RTL8922D. Patch 2 depends only on
patch 1 and the series should be applied as a whole.

btrtl.c is renamed to btrtl_main.c so that it and btrtl_enh.c can be
built as one composite object while keeping the module name btrtl.ko.
The CONFIG_BT_RTL option and the exported symbols are unchanged.

v12 addresses the Sashiko review of v11; see the changelogs in patches 1
and 2.

Testing was done on RTL8922D over USB (0bda:a82d, chip id 55) with
rtl8922du_fw.bin; the boot log is included in patch 1.

Alex Lu (1):
  Bluetooth: btrtl: Add firmware format v3 support

Hilda Wu (1):
  Bluetooth: btrtl: Add the support for RTL8922D

 drivers/bluetooth/Makefile                  |   2 +
 drivers/bluetooth/btrtl.h                   |  90 ++-
 drivers/bluetooth/btrtl_enh.c               | 799 ++++++++++++++++++++
 drivers/bluetooth/{btrtl.c => btrtl_main.c} | 233 ++++--
 drivers/bluetooth/btusb_main.c              |  26 +-
 5 files changed, 1068 insertions(+), 82 deletions(-)
 create mode 100644 drivers/bluetooth/btrtl_enh.c
 rename drivers/bluetooth/{btrtl.c => btrtl_main.c} (87%)

-- 
2.34.1

