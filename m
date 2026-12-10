Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898756;
	b=SX1SG3OqqXF/CZoHmwSprRRN4dEc46NfErbqEGyDHyZFxu471JAXABpRUgr77K5bPfmZ
	 SUmmsYvQ1wwN8oz2taayPWJnTt4/+pgF5hi2AG89R6pYhD12nhARMFqss4ZJWfQXDD6l4
	 tjIAWStgzFJeG8JBPogP3+Uq3t9F8QDr4eP8AM7iirKRwK1ARpec7yuON0nxNkPH1TRsQ
	 UkT4UuywbzBMYXwoqHl4vsnrvYazOkYUWqLyEAYMFoFpQH5RBzMaZrpMt+V6SCUP8sbj3
	 yLTV6WgvSP6THRs+GNUsy31hjuMVUoA+jHetbMAjCc2LEABHHGSPR4z+vXEFTtjG7WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AmWmj8us9rwoqUOGQ/n6ZsMcVhqlaEFnKRXO753OWmA=;
	b=Fmpk1YyUkICJ3DHfKCwyAErPI2Ti9l+JAPWS5CIEegRymmSKPffpvTXN0N9tEHlxFmlH
	 GLZ5SAIOEmErRezucYsQO+jhglm65GjtVdgUu0eWEHDzh5S3Imfa5wSa62pViq5BMarAt
	 aBwQDybCW4fyHJNMSTLc2kMygN/J3FmOzYQZmmu+pjJiAJTbuEIqt9Nvz0LsJXpOg5afU
	 5ESamkf7bEvZ3h8dCKa0ijFtdEdP+7rRub23fQAjwugJWUR9+L202Dkb6RC9VSKoRcKgY
	 j2yo0RwzXCO7gLY40qw2klQYBBvkIuGN1JqNIQN1faMJC0BQS2RcYWNJlBjVVYJ8uQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=JJk+7Gw4;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247B4606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 247B4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=JJk+7Gw4
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4aa5833c263so360503f8f.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898753; x=1797503553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AmWmj8us9rwoqUOGQ/n6ZsMcVhqlaEFnKRXO753OWmA=;
        b=JJk+7Gw4XghLvuh0v39xRchstKSTtRHprxC/JA03B3o4qLFIDzhd0UppxdNV7cPf5Y
         ud4q1y5rl0v6pDxT4BxnZy6mvENZGjzP/EAb/VLQ0YvM2/xPkpTtcEXNE9CqVK0kkH8O
         DAWrut1TgpJzZe9B65JUVX1CEaMnd5Vq+0ITA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898753; x=1797503553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmWmj8us9rwoqUOGQ/n6ZsMcVhqlaEFnKRXO753OWmA=;
        b=Rs0VUYyXYmiEvO/GqNxWp2RPTjERzn7cE2qS0NVMzOY48jPZTMyQnzT2b2LkW+9amH
         mjfCLtgrHsxls/Op2dYSFeaoQF8bVpBqwTDBl1VA5214ut5xaWL4Omh5OZxy/6GX8AOR
         QH87BELlyYpuzVmB4jTX03OUsx4UNE4IdYLvgBo27q2oiouUkcda9JKyAPdwL5jz0+sc
         76yQURRsLWE6X9S8no3s9EScNK4WFkUw/9gl+ZogMw8DS/DFs96rWpWwCL3IUsM16CrL
         vKMjrd0QFhN3OKa0EilHGGV8F9Px4ZnjRvfc2azrJePp+3rMEN6L6gasNxNgAn6SoKLB
         ID2A==
X-Gm-Message-State: AB4q+uGlhKpx+23RrtyvyTVPC3Lj1SGfVChy6ccW8vwbbSszIjMBHoVY
	DCm4dY+wulX+8TSkNBg8P+2xYcRXHdhp4yk+qrrpZvY+BEA/n5aGatuxFoVZnCWhLLbu+G8F3WT
	Xi/lJZtg=
X-Gm-Gg: AZFdTZd7dRtRKigy5XVkXi8O2s+/hUcRgnHW8ssggcvHUurEq1ABW1P2JAn0GCy3mns
	2pUO4w9edOtEjk79pOrDcdEtKAsAB3k+JIyYYm99NfJk9XyLvFAm5xgVak2eq8AxPgArWGDMXSd
	vwaU6Nb3rb26B6d7mjy5nI9oUtK+5RFZXBd5qUYSf/x0glGO/DYPGKWHbk4qjKMgTLH43gQWyPW
	6BGXfIxD5hkspQlP0roxPHt9tsmozZn0aNyNTtDh1E0r4CsFiLRnU34A2CQtVKd8+r5lxR3lCek
	g2hqC2ghN6DJZI8b62pC43TxXDAEbmu2fETN3W/SVahkb+IYjok+cCD4Ei08TbJHSMibJaI3Eq1
	I8Vsap40Ih/mnTAgdBahu37crldaSknmlKyc3AVhYpNPYr5SIEsMnKpU6T8BN998p4MwL6LBuja
	qlyjV8/za7vHxm0NYt2ugV0G3fJUeVtAs0mmTenXFETLmFc7gzcdgGKjOTd+B0LZ02u5i9wcVK9
	mduVU7b7g0qD+/XMnP8fCzwztqQMAuAE+2ANyjssGjzNUodOn9aNkk3VY818p6W0htAuxLsWLF5
	ItYOjcvUKYbB9UFg6GBkxRASaU1iiXOmjmF/f3QayvzWRDtTgA==
X-Received: by 2002:a05:6000:455a:b0:4ac:5eed:1d62 with SMTP id ffacd0b85a97d-4e047feccc8mr7102956f8f.10.1796898753258;
        Thu, 10 Dec 2026 02:32:33 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:33 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 00/10] AVRCP browsing fixes
Date: Thu, 10 Dec 2026 11:32:14 +0100
Message-ID: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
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

These fix AVRCP browsing, mostly in the controller role: the browsing
PDU length is not checked, the player list stops short of item
0xffffffff, two notifications go out in the wrong byte order, a player
addressed before it was listed is never browsed, Search in a folder
whose name has a space crashes bluetoothd, and listed Now Playing items
lose their Name and NumberOfItems. Each patch has its steps to
reproduce.

Simon Mikuda (10):
  avrcp: Fix not checking browsing PDU parameter length
  avrcp: Fix listing media players up to item 0xffffffff
  avrcp: Fix byte order of ADDRESSED_PLAYER_CHANGED notification
  avrcp: Fix byte order of TRACK_CHANGED identifier
  avrcp: Fix not browsing a player addressed before it was listed
  player: Fix crash on Search in a folder whose name has a space
  player: Fix missing Name of listed Now Playing items
  avrcp: Fix NumberOfItems set from a reply for another folder
  unit/test-media-player: Add test for stale NumberOfItems reply
  player: Fix Now Playing NumberOfItems when its content changes

 profiles/audio/avrcp.c   | 101 +++++++++++++++++++++++++++++++--------
 profiles/audio/player.c  |  65 ++++++++++++++++++++++---
 profiles/audio/player.h  |   1 +
 unit/test-media-player.c |  40 ++++++++++++++--
 4 files changed, 178 insertions(+), 29 deletions(-)


base-commit: 7059c22db485a2586c274a810df6489b011264b6
-- 
2.43.0

