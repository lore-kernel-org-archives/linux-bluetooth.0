Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189511;
	b=r2gDdrbG6WstD3vrN2pNXzh2NoBv4HATR8Q1hCXnOPWT2KEiTm7aa+uUUszGEov0pTiV
	 IgO6fCCMqdHOPCy4kz3B5xxiCe6TsGyUai9coEH6IeKjpMfeAxgwuGdKHr2EcH1XEm9SG
	 G0A+UzAfyx4OFfv+/F0eMHsr6gmWwmu/SJfItg9WTUwneFMwBDTHxZkNL4S6vvWh/BW8/
	 7tjmq8JpSLZuyEJ51DMsFGCDm5MD1iYTw1lUWNF92GGUhDDWdLyEDiM7KhVQLptdfLKlv
	 OXWtJHLwcqfk4V48lSuu3WURO3Q7i3Me6JwKDmVBGXXI0jX+8EnGyib6o1ImAYYBrIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7fRAvWXZdoMZ2YiWTFygQKpSxxK1usruN9/OHANrg9E=;
	b=2AN41PcqSSl9TPJqSx8ImU4wnuLzEDCAbkIuGPLJitgJlovMP9EonvTebPwnpQ7tjpuu
	 RFush/a4RK37PvowCoTY/9Zkbcma9Ja1XtAlcrxCsiIyh9ZdYeMfcr3tTvwwlMHm5iT2V
	 Y5vXJeswNzn9Ml7Y1dAax3pnWtZEmi8hXs3/rP3n2RKJ0m4wn2SjAQbBIc1ixAOiRwuFc
	 wY0H+E2SPAgDBlvQN+iQYMsDVKxGihcZZMe8v6M5keV4tu5tv17uQcs+xUEX24x7AWaqf
	 MrOk+ZmZ0KxDM21znF23ZqWNcDy3fVoEd66d1QZLeLOBX0+p6+laCnY6SNgWmex7oLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSfMjg9X;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A462606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 09:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A462606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSfMjg9X
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f715e64388so22286655ad.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 01:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189511; x=1798794311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7fRAvWXZdoMZ2YiWTFygQKpSxxK1usruN9/OHANrg9E=;
        b=sSfMjg9XU28/oYo22A5UZYSB8oZYisBEwSfD6KdyFHPbAdkmVjyX8TedxdTO0SfBIr
         uqRkWDOijoVUbCdt5gjmGIl01bzXaGtqOqYOwSubFFZraoStzP7349laU1y1Gd6v25Ps
         bEmPpYXAgbXpH5j/GDQMVkIsqmrHcZ8ra6g6aQNXL0HE6v67QmVMsaeCc05qbtbSe6/I
         I4ogmHskbzWy3hazsnfT5DDrw3Uu7MSWPaMzvbpNnkGxDwGRk9DTfHz2IdHLkbY315m+
         6/mcFo+NL/7DqYveiyPmJSPZ6899+sYYRxaP8ztEFZhXe4FD945vUnVaP2woMvdPM9VG
         k37Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189511; x=1798794311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7fRAvWXZdoMZ2YiWTFygQKpSxxK1usruN9/OHANrg9E=;
        b=mtCtNiZ1nVEbbewndjXqWHZd5BcT/fcoICRwSpjaMo7mZamEpeu/3B5/i4ggKJpMG2
         OxqUVQY6JyRZs3XYYQUj1v/Aibqzn93EGaRXANr40/zKAbLyIziD3/j38E/aYJWdLRse
         10Xa4dxiV4QMufS0K28p5qI5Gx7am4wHqLxbPx04iGKNlAbne9yIAEMuXkaOjXAlYe2p
         5zhg2oeCVlDJ++r1A0Co83QizNMuPlMhM8bMc9OqqaDeoPPyLxVngY6sN0nJGRQrYkVd
         Lg0LwlehdwOir8IqZflSzuBLlnKsVJD6m9Onv0AX2vxUklMxvaR+0TXLetNhwRwKtDrT
         u4lQ==
X-Gm-Message-State: AB4q+uFvOTgtuxmhEh/Y3bttAqcRePl4N6xF3OqiBj/k4d0pxsAuzzMj
	YfsbjFzcCEMhQrrIEWubsmQu9qvF0TdJzsLP26RaLrpIpan5aaEkj6Oj
X-Gm-Gg: AZFdTZfWRkHwksufhtAC+SojG8ZtcBGHbE59aTATi+AlQfGYMww6deaX6xAPRVC7RR0
	qFiOzA41yOEyNF9p/cdLD+tgERxKmOeCy+3mHlOKpilgVsnfsoqtuq9PqNlBwURh9JWIn1QRaDZ
	b63jqQdyGOLSUL9X1YS9fttA1ippIvXRBXeoCtoSTMrMCvqry4vYAqF4180DY15eDEUoQt4lt/1
	kqAzEAkiRDxe3w/Zg/yMqfLcWCY3Oni5Tb+WTd8bU+aw65dYx20nIj1V0gOjNxfWHv9iwAite7K
	pIDfRysKODKILaHp/A+L1f3ocewNFbTAh8espYI6/Pg9QcMQgjXBSEEbGmNn94mH95uGFesoJLW
	iiO9r91GMp/j8JDKvogqvEF0yw04rAH/KwMBOSwEszktpTDokiETPnqIj0MDREpadsVSFE8UIqz
	ndL5V4r/3rJ1omnQpADPIKxIYLbReAqlqHCm9y66dJXdB3VCTUPcK2BpYA1MwYc4MaarlXM9mXY
	grpdgYI1jKMKuz2AO21gkgciPAYkdkvk3BykG718+DbDYim++UnnKH/bUP9Z1/gEowgPqkmNdsf
	UjpiY2dEdcJxG9P4h7HHnuq15BqTiIssJzhHpF8hnARMCg==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr7491838a91.8.1798189510769;
        Fri, 25 Dec 2026 01:05:10 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm31938420a91.6.2026.12.25.01.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:05:10 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] Bluetooth: L2CAP: ECRED PDUs over BR/EDR
Date: Fri, 25 Dec 2026 16:05:04 +0700
Message-Id: <20261225090504.468224-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi Luiz, Marcel,

net/bluetooth/l2cap_sock.c still has a TODO in l2cap_set_mode() for
supporting L2CAP_MODE_EXT_FLOWCTL (ECRED PDUs) over BR/EDR.

Is BR/EDR ECRED support still wanted? If so, I plan to implement it
(advertising L2CAP_FEAT_EXT_FLOWCTL / bit 10 in the extended feature
mask, dispatching L2CAP_LE_CREDITS and L2CAP_ECRED_* in
l2cap_bredr_sig_cmd(), and updating the BR/EDR connection/security/CID
paths) and add BR/EDR ECRED test cases to BlueZ l2cap-tester over
hci_vhci.

Are there any constraints or in-flight work I should know about before
starting?

Thanks,
Cong
