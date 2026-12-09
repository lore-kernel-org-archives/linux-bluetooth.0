Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809647;
	b=qb7wyVfxRF1wzZK9I7T2fuoBWHDVK4b33odJLKZqFxLMkDwm1IH4O95VkL+hngTHY972
	 HCLajEN71/wYhlgpCFd0FcvC+bbVKULE3xEKLMLQGMf6bjCU3/4k38OaGAQovhjzCcmVG
	 +fej0ghedEeY4jz0G2PtmSXWkxGnhHrv015uuSSagvWbuAhFqwk7bMTaQhG5gQfClJ5ia
	 9Af48WhyvPpesffOwe3qUNvK1PHL37qXrqbKuGG0vjjq74KkW9LoLpJR3rFffZnOQYyZN
	 oYZpIhsMUV6qT7O6/3m/GQFCWut8cun33oAztqICaS9USF1y8DAgZ9W/ZtuFYCvYjhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809647;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ULctKnMEHH8PaAqxt28u6QkG1gE5NSW1h4sZ7+m510s=;
	b=JuDCJlysbE5Sn1VBhkSMioZ995VR6n+mmIuxw5tgnsuO6epFYwXXv06SPM4gKumSww7C
	 Ebf9iTvG7sdBugI3cDzg4DJz9lblhsPR574Y3M+NehvtXXcuxzuTWbJNGZIugQ0Yqdy6m
	 rhMMiiCRLd/4PJbWQ7+QD8pX9I6/9bNZEknCcGEN/7HtyJ66BUffBG5Aw20c60z6b33Xy
	 fdVawcEbm01NX3AOAF3Yt7UZstAk4Hf7j4BbhfifLUIDY1LfRMlDp2oclTFI14fHHUJ/w
	 iXXqtnA77V21g4VxgnhwRs1k3AFMoTWVsZTdCXUFziLJsVua1xKCUQjWSq4rry1gKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Dh1fhiVK;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4608F606A32D;
	Wed,  9 Dec 2026 09:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4608F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=Dh1fhiVK
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B99lG2712659951, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796809636; bh=ULctKnMEHH8PaAqxt28u6QkG1gE5NSW1h4sZ7+m510s=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=Dh1fhiVKppCZwpIx8hPoNEZMz3Zvqj4PkSwliSLTZ30DqQNOGDhnOuEW1dVCSAV3j
	 0K6zqK70AEZoAvIaAKgYRsTDWh0IsyN9a37H7q5pwm6THc1enS9o2eQmShsBFJjpUE
	 JpgoBTpMdl+rj8aaiuwd24xPZk+n7O/u+RQTY8LWmcqf/AiY+rIdsqqCx3H5XbPedk
	 VG1W11f3LkExEQdQJuECixna+mXas70QAInU4jG2XNM7njyMrQxaKMiQUTQ0A0GrOq
	 0lfUF6KJLKF3IV/CLDJsjwFoQa+GnByOCHymnc8qe3Sy+K9n+eX+Q6PUo2EuNxK+YD
	 ECZrxxGDBGpcg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B99lG2712659951
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 17:47:16 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 17:47:16 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 17:47:15 +0800
Received: from localhost.localhost (172.24.54.48) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 9 Dec 2026 17:47:15 +0800
From: Hilda Wu <hildawu@realtek.com>
To: <marcel@holtmann.org>
CC: <luiz.dentz@gmail.com>, <linux-bluetooth@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <alex_lu@realsil.com.cn>,
	<jason_mao@realsil.com.cn>, <zoey_zhou@realsil.com.cn>,
	<max.chou@realtek.com>, <kidman@realtek.com>
Subject: [PATCH v13 0/2] Bluetooth: btrtl: Add firmware format v3 support and RTL8922D
Date: Wed, 9 Dec 2026 17:47:13 +0800
Message-ID: <20261209094715.3018258-1-hildawu@realtek.com>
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

v13 addresses the Sashiko review of v12: it rejects out-of-range 64-bit
section and image lengths in the v3 parser, avoids a signed shift in the
firmware version, reports the firmware version also when another driver
has already downloaded the firmware, and moves the explanation of the
RTL8922D changes into the commit message of patch 2.  See the changelogs
in patches 1 and 2.

Testing was done on RTL8922D over USB (0bda:a82d, chip id 55) with
rtl8922du_fw.bin; the boot log is included in patch 1.

Alex Lu (1):
  Bluetooth: btrtl: Add firmware format v3 support

Hilda Wu (1):
  Bluetooth: btrtl: Add the support for RTL8922D

 drivers/bluetooth/Makefile                  |   2 +
 drivers/bluetooth/btrtl.h                   |  89 ++-
 drivers/bluetooth/btrtl_enh.c               | 819 ++++++++++++++++++++
 drivers/bluetooth/{btrtl.c => btrtl_main.c} | 233 ++++--
 drivers/bluetooth/btusb_main.c              |  26 +-
 5 files changed, 1087 insertions(+), 82 deletions(-)
 create mode 100644 drivers/bluetooth/btrtl_enh.c
 rename drivers/bluetooth/{btrtl.c => btrtl_main.c} (87%)

-- 
2.34.1

