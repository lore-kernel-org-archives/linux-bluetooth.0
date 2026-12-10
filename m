Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937146;
	b=oZX04NvAxBcyzjFRAiydYbCt0ck15ZOj2AmqkOCXn0QQGjFf/2CqkLySw+QQ7ild5tYm
	 DxWINe3tGhOL+im3ryBAVtYaLhLoAT85tQIj6i5TrswtzACrrSJ/YVjmsSfQQNznIsaGp
	 uv05xJJeyQOLGkuOAcyiItGfPvo6qrz+1Ti+dk8GpuGvEcwaWopm1CI9YgeUEhMRFjc6e
	 N71SPgPTzeYp+s4BdRUMcAbWXuByGTyrdGAJ8RhqxzfQlVGmLLfYfF8dIYXCvxrw2sUFU
	 CHmkLtwDqxaKhGy/42SM70aMW5/0yaJ9hb02IHhGQu8hnWw+i+Dn5IJgewui3BVR8YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HHTWqLy0B2IMDr2eII83sDPhjF5ZhmXRBFzMAZzwdyo=;
	b=imX8xbEmBjlw69yZqtgvXnYWPthB75a5Hxjgx1630LFy2qdTvsC5TUZbsXPmHJuXqyxR
	 dWfFdSFwXFBo81qP6HYGE/X5HsPVhzwO+czyeVMJtysBbVnxo/QzIdH/lwnxenJM7FSYn
	 jq/fV0p/NTrBGHtOGMSpixHsmRNZyP9IxjOHHIYqCUg6ud7ePAYu+zYJjdNlfRpwxRcpe
	 O0vzu1Jp2uxQCUDQnesY5ucMBvLkLE9NTcb85KJD86Or0bQ0f0eQHWtOj4ko/yml6DhAH
	 aGxrAAj1NQj8NZ5ewkBDf3GnxTcEsUgLSZacHpUAo/SQfBloJGQiMKTD/Mpu+/R6dRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F43YugXt;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5749E606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5749E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F43YugXt
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f04c29b1aaso119833e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937145; x=1797541945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HHTWqLy0B2IMDr2eII83sDPhjF5ZhmXRBFzMAZzwdyo=;
        b=F43YugXtnLASN99eXYQRL6SmiAQcc6hqD0uku1q3ZUOqQpKIlz39h+ijvQatwAplg7
         11p5AfUkUBOM8Cp8amysz5MfoiMgyMk/bG34P7cqCFPoq1yqFQe81k81mb2V/d/S+n+o
         6uZuqVRTp98xPAJKJdgmsBlPKZ/aO+dy77oBgbLAtFjkhpbLClDIaXOuCqebQC334tDk
         Q53abob7S9zbUjajeTJqLpt8ezkfALoSzqqCEzq2iH3ijzoVra/uovvdsZDjadGEmbR/
         nV3Xt6Ev6+vou9MPDtPhjrzgFvyoy0qg2WCwMpm7bOLd4UCYUoN3A8Su0oBHsM3ZpaNK
         XKgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937145; x=1797541945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HHTWqLy0B2IMDr2eII83sDPhjF5ZhmXRBFzMAZzwdyo=;
        b=qsC6w7ez9vi42kVKg+5wmVZEWm5k5XJ9m3VGIp8tvW+njco0NwX7fXDSpk2W+WbAXK
         H8vfSesP1uNilRKVpkQwvPGc04M8E8uDhRBpG8g5fXehAkeyEQtE/UDOmfqgdacPNm0N
         D0HrA8mRHiNwSpRk9gA2tSG2KiBtdJEXcqk9TqzBP2Lq2JBdFbsQt/XuqhFhv9h7C8ti
         TMvwYYYI+CgmWnDdHhpvq4+2AiYgfY+zUrrnngjjo3yzAsiUBaePWCOMAkgkqfZ1UDb7
         Rcr+R43laPGm52zt2RXzItgTzsp+3NVgh3dX/0uDNcLzz5a9fs58VRbCsjzTNZCyADzl
         F4yQ==
X-Gm-Message-State: AB4q+uFtS2Hj6EU67JDtERFOIGiqjQHU5k1P7sW/DFpikeKzpE+6g/ec
	Pt1ltxvGIySHcADiAz1lYIF3jrW5omKMyivzuaxWhROodBiMf/QIpoXL60p/118U
X-Gm-Gg: AZFdTZdZ99gQKDtjE+Slfn1ebGxUg/DrePMHd4HLNESrrWTJdlKmrXN6mDdSxCZ2m4j
	Lh6+HCHYX3i1k0+BCSY/0CMiP7Tmj4IXahlm9F8e1yh26x289D6DqYMNsOBBOH/2Jbp2Mb2ka07
	5SmzNqDHqjpQY0YvPzBCdXdXlEOznSszIXE2FrqP7upDeL9u5lgaQk8mt+PGsy4+cs203DlbLLo
	2Nlahb4MhQBoO2QyBQo4gbgjzHpbkSQHrXxVtPJ5lf6rwIHXNXPPeUzmocrmzCMsVFZrPH3IE8H
	yVvlCf7LVbGSWNhMCEbNloCK5666TJvGjQ+Gtez0XOOeAcspBcCinbps6e8DWbd/DJ0PiGofBOh
	ErTu5w+DnioKTFpEc8b04+YXmMiUBMiDEtNZTLac7w74R8PT7WleNHbA+Hl8F2LA4fFLxvKakSn
	1Nc+MRZAvqUBJSJvwA01wFhO/y64yzi4ootMekF2tb/xDNWlCURevQGmZwAa6BC61OhU1an57T0
	OzbhoLb0uSExlMimi1rEwFHujH4XJE9vgbKDJ6T/oaDGsKTZGftT4vZfJvpCVRjDGJC/aKOY/gP
	W7/vyPKbQe473Lida/cKr0dsaTQD+EoZeLcTwmtEAc5pPoOgl2Q7YgvZMAQwPcBP0YfDrq+A/ed
	Cu5bFJzrqzzt0DUtQPq0d/uEe46mB9gFG+iTn4UBy05qZXKNfT0ko+Cc=
X-Received: by 2002:a05:6122:7cf:b0:5f0:fd1:c8db with SMTP id 71dfb90a1353d-5f0675d9134mr671140e0c.6.1796937145358;
        Thu, 10 Dec 2026 13:12:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.24
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 33/39] doc/functional-bap: Document broadcast restart test case
Date: Thu, 10 Dec 2026 16:11:41 -0500
Message-ID: <20261210211148.3821870-34-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe a broadcast sink synchronizing again once bluetoothd of the
source is restarted.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 9d522bc7bc56..211979c520c9 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -682,6 +682,35 @@ test_bap_broadcast_ac13_transport_acquire
 	Unlike the true wireless pair below, where each sink syncs to the
 	BIS of its own channel, a single sink syncs to both BIS of the BIG.
 
+test_bap_broadcast_restart
+--------------------------
+
+:Setup: As above, with ``client/scripts/broadcast-source.bt``.
+
+:Steps:
+	1. Sink: ``transport.select <transport>``, answering the broadcast
+	   code, as in test_bap_broadcast_transport_acquire.
+	2. Restart `bluetoothd` on the source, as ``systemctl restart
+	   bluetooth`` would: stop it and start it again with the same
+	   configuration and state directory.
+	3. Source: start `bluetoothctl` again with the script, which
+	   broadcasts again.
+	4. Sink: ``transport.select <transport>`` on the new transport,
+	   answering the broadcast code.
+
+:Expected:
+	1. ``Acquire successful`` and ``State: active``.
+	2. The sink loses the BIG and its transport is removed.
+	3. ``Acquire successful`` on the source.
+	4. The sink, still scanning, synchronizes to the broadcast again:
+	   a transport is created, ``Acquire successful`` and
+	   ``State: active``.
+
+:Notes: Once every stream of the broadcast is gone with the BIG, the
+	sink synchronizes to the periodic advertising of the source again,
+	as when it first found it, and finds its BASE again once it comes
+	back.
+
 TRUE WIRELESS BROADCAST
 =======================
 
-- 
2.56.1

