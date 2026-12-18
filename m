Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579326;
	b=ZCN9eGFTke6yaToI4ka8E/g7M8VhzmRgLkPIeHg6cUVMN10TDerpoUXNe+6bKgn0KCq5
	 bsxfBnwbwSNtQsYewB5drkEySQmrFBYJRWLTGHbhvNsSriMcyaBo9tOqGP5dymuAVcT0q
	 IGHznrxn7lTE149FRUy4yDr2Ly+1GlB/51kqKmQ5bx1UvvMFFEDR4Qp/IKttbybqKE7Tc
	 uNYpo7SQQSOTxipe/BBFyhZho3/9PrJMvgylCS7lqg5JvgB+/izxq+7DYv0ujBHrAtWB/
	 yivaXmQPFpL2UJpk48CmtKbuaLt0miXFfGQe/X7kzzIBYbJobm2zf1TIvuwokN0dVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/NhN2s/zs4gC+/gKxP3FkchB7z0ZwOHLaBfMJXzhWII=;
	b=Lvdtv0VGISYIl5pDwPN4s0JTe7QZuC5mmEUpHHR8++7OYqs9bDtBBk7SWBc8yaqGkS+4
	 F5osVAsdBsjXYazZiJQc1IB6btbVvnSJIXpGm3YTI+CjqFOcDnAq8Uyi2OKHrZW9GLMxR
	 GEPpy/7lrFI+wqjivFzVfJcXTCUtqWPb77Rs8WRSVOz0QyxEJuhljJvetbUMxL6in22lI
	 7gxhMAWjrmcNy1iMG4GAT59TzhoOMJ+IRjFVnwPS1PvWHWexVFkXeJ/EZYoKNmavSsJpb
	 fhwavAXkJXeM7ktFnqchbIQE/qm+WXfZ7dJdx3JIB1l9e0SAKd5gU9VzyJngQwdysGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=DqaiOZxm;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F924606A33A
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 07:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F924606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=DqaiOZxm
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b2069b8551so15145141fa.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797579325; x=1798184125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/NhN2s/zs4gC+/gKxP3FkchB7z0ZwOHLaBfMJXzhWII=;
        b=DqaiOZxmv+1Je/BiCN8i+Axq9Ltx2t26GlpX++pTom3LVii6CFT1Paah9WonLLafXZ
         gj0fdf4hPMG4ImERmzU/FHaJxUVkGccnB+9KhttTnTaDACHU+NwT+soFGiBlb8sXHkh3
         OgBT1tkvgzf84OvTwwna/fpCombRXD1ew1WVg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579325; x=1798184125;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/NhN2s/zs4gC+/gKxP3FkchB7z0ZwOHLaBfMJXzhWII=;
        b=NpYi6X2KNf8hz1ezB96S5Z9xMUS3sHv8FXQQynC4ifVoFugctPbsQtldjYkp3zffnO
         iVCysX1lys65NMRUFklFHDGrUEZpMi2mmZ0FNlI55EBnTIye/Es5+ewEwIcrEELbLj9g
         NhieIqfTXNpmE7yRlvjv3IS7darm38JA1frByI/FsYzEDoFOqlmpkbqW9kRGG9+PPgAq
         CYpsFYksUeYDhiVolLoW/gKVSe6wS/zX9Ir89SoICs0YPzow4zNTYoPMZ1fG2tjIwfoA
         1zxszsBfTgEWtlTtRmkawkgcbli/DMZyxBoHwDZ5v2GIRtk4uWQkPgvLfJKhxHX4OYmI
         Ku2g==
X-Gm-Message-State: AB4q+uGrsD7Bb1xdty1QB+hShnSm1XGsnhJbXRE7dNZLDLZKdY1ZnVo4
	qgQ7RORfWFcPgWR6O5kFXizJArr+KwjDfUdIa6T+2IMib+rkrwGVh20PmeA/gFx1uSr2B7SSjns
	tLeCrSsMBQg==
X-Gm-Gg: AZFdTZe6IeL7SQ+RhPIKYAeSOD/HZMIzWpbSeddGQWZFHsCI8f+2j1cQO88O44e6TLB
	77mGQsGd59HtgCMMrJ9SI9HIWSAfECtC2BldHhRNS7g0f0OnR+0dKk9z7WvTO53JObgvojfFnwy
	zwU3E3LL/2Liep8tFARnBE7OYmqOJEITmzUc6hOg1Ms3+WAPkFZtLFYMcL6stqNoht6arjTXkRN
	dtEaYjYXLq8VAe5dLG28N+r5fSFaT3woiMJVwvC80ZUdPTdHeOyfJSrOQ8XWHKpxSQ9/zfzUq67
	WODooxZnCK3woB8NKIsvm8lBLj8t4aaDapMVgtxZsm+e3SKOWmhAdBllYaaNi2K7C4XBKUG2IJq
	RCXv7i3fx4YZh5FTOsp3IZgtzZwVkwYhbbCldXWWpxrjYk+E/7ybKv1lbC0CXUxXaceRlQejLG6
	WPYY7e06l9hy/RzD1gt1BEv8Wotf0OsG0Ja2XMnr4i3sgjINCPA2tdU5bWeCEnCAxPvvsPXM7hH
	EgF3Db8pk/YkXNbf1htj3tAG/XRNm370qe21b9j2bvH2qcF3E2K5XsVw3l1iQJv/37Xaw0NCGeE
	6AwnYyKjRgWWIoAJq/Dia8AcTGnZiZP01ORJ6cimZ46NYGcsrBhnvwSygvnlV20gCdIiai9kcil
	UFpyiW1rjq9cZmYr1zjutS9KJvQC3+hq0Ii22m1PVObZuO6STgCz4QeA=
X-Received: by 2002:a05:6512:1288:b0:5bf:aee8:7b4f with SMTP id 2adb3069b0e04-5c56cd7cc4dmr309376e87.27.1797579324594;
        Thu, 17 Dec 2026 23:35:24 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56d5ad75esm249976e87.35.2026.12.17.23.35.23
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:24 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 0/5] avrcp: Cover Art in the target role
Date: Fri, 18 Dec 2026 08:35:18 +0100
Message-ID: <20261218073523.2713073-1-asbjorn@hanafjedle.net>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BlueZ implements AVRCP 1.6 Cover Art as a controller (obexd's BIP
client) but not as a target, so a car or a headset connected to a
Linux device has no cover for what it plays. This series adds the
target side: a local player names its cover with mpris:artUrl (a file
URI to a JPEG), bluetoothd runs a BIP responder (OBEX over L2CAP, ERTM,
dynamic PSM), the target record advertises it, and the image handle is
returned while the controller is connected to the responder.

Tested with a Tesla, which shows the cover next to title and artist.

Changes in v2, from the review of v1:
- A BIP connection is accepted only from a device whose AVRCP control
  connection is up (accepted and authorized), not from any device the
  adapter knows.
- Only the native image is described: no 200*200 variant is advertised
  that is not generated. GetLinkedThumbnail serves the native image
  only when it is a 200*200 JPEG (Not Found otherwise), and GetImage
  with an Image Descriptor asking for another encoding or size gets Not
  Acceptable instead of the native image.
- The documentation says so: a player gives a 200*200 JPEG for its
  thumbnail.

Asbjørn Enge (5):
  media: Parse mpris:artUrl of local players
  main.conf: Add CoverArt option to AVRCP section
  avrcp: Add Cover Art responder
  avrcp: Add Cover Art support to the target
  doc/org.bluez.Media: Document mpris:artUrl of players

 Makefile.plugins                 |   5 +-
 doc/org.bluez.Media.rst          |   8 +
 profiles/audio/avrcp-cover-art.c | 757 +++++++++++++++++++++++++++++++
 profiles/audio/avrcp-cover-art.h |  19 +
 profiles/audio/avrcp-player.c    |   8 +
 profiles/audio/avrcp.c           | 132 +++++-
 profiles/audio/avrcp.h           |   1 +
 profiles/audio/media.c           |  56 +++
 profiles/audio/media.h           |   1 +
 src/btd.h                        |   1 +
 src/main.c                       |   5 +
 src/main.conf                    |   5 +
 12 files changed, 972 insertions(+), 26 deletions(-)
 create mode 100644 profiles/audio/avrcp-cover-art.c
 create mode 100644 profiles/audio/avrcp-cover-art.h

-- 
2.53.0

