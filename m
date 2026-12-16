Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428056;
	b=aUYfQU9ylBT5kSOkPMtx9eUZ7pJgpTh3EDuamm+KZcDDx/3DWkCDtVrso01N5R/JIfXJ
	 egUvrtibLb7qc06Anwx2fozCqe4oRHbEwxKb3fdik+qvHZknVUJktFyBIei+TwfX6OGyX
	 THCa71MLeRvrsupGQXl/mBTDnv1qv15GiI9KMe4jSU0+TBehsoMVAlohU9NnkjP3Y2yds
	 5o7RdqP7Yl8ccP2u1+qXIBuU2x6q5C4DgoOmXbDXLUiX4wGUAx/z20u3wcjjX+AtBLE6K
	 x1mXx2OboAtrqmFO9l1539jJmmN5lxACFfzuvqs8v73QoOs+6cIU70CfWAlG6nPX5uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=89ectauhYDCK8N5VSr3ZvBKND+paemuw21Ofxohb8QE=;
	b=GCHb2M+K+rY/cKRsPvlaiLksTgIylfB3+6uGLG6GtejR01gL6bKQaYCh5yNnjskyHSG6
	 F1dv4eqsC/hdsrdYnkL4LzF9jHdMxoR+Yljvpe9KK48d7JVTyJMI2z7RskvpzTYdmhiPp
	 /gs5c2tsODw1ioxmvpl/2jhKFjtGBiPDQfwUUVPBWWkXPVUlgkKkLEqtf5cevgFPpUrkM
	 iwLnV6r6t3vT84pvYeqYG53dw2ui84Kt7rLqh1ks9nscSus9/8Bk69aP1OyWZ3cM9UgZl
	 j63Ecd4fytkFNqFKDe40j9LLP5cIFenLZGjCgFYr70eOOhhL118EZxNTbd1+t9zaWCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=Bqn8HAxL;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED36606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=Bqn8HAxL
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c37939f91fso21874e87.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797428053; x=1798032853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=89ectauhYDCK8N5VSr3ZvBKND+paemuw21Ofxohb8QE=;
        b=Bqn8HAxLd9hIBSQJUn3bUqpWg9PULX8CwVGRhmrwcQNqX0bcHWE3akg2wQdYTqBaKI
         RGhd4h62CgUlX8Jdk/ouF1TVO2Jy5o7DEIjRmcdvPM6mDnuipI5NGgKqIiYBiYcfO0Le
         7cCzPen7MXIes/Vg9gbOr1TmtEuHLPaBDoXhg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428053; x=1798032853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=89ectauhYDCK8N5VSr3ZvBKND+paemuw21Ofxohb8QE=;
        b=aAz3yG8Qz66WkmQxUBJFbFO1r8/A/tbXkc0birE/+0SjCT9xl06DLQv7l/pI6jgety
         XHDjWsPppmn9bZPJHiWje5NSmKe6LuI+MhyRGrBoLcEElgKj65SYi04QE8CHnQXxZ9YL
         XIM3YiCsyQCJsZfh81gnVKGQBJVLp6OIFQKt/pH/iaOU2ffE6FU5bt7SLO/SIQaMCaY4
         rwpJE00xC5K4WifxH84V30MyFyg/uxwCh4aGSOXdD8w4X+VHhQitUiXwp36pOwgGkp3f
         LUHgFAA62IdhvmYZBbPXXAEWvD3/0kIXK7+O0QDLNf6BtXZpJnrNtsOHQdTXMHXurYE5
         CFbw==
X-Gm-Message-State: AB4q+uFC9LqApA0aDBvGkimDRD9XvqAbRoZV5qVgANbXV3ociKZT7NBJ
	elJFH0sA73Gajg8/bJzLcZ0p/bhVuYYRX+icbPijSevy+ALDtgwIb9mbevEo/4o5yupKaUWLwmW
	XJQ5w08pn+w==
X-Gm-Gg: AZFdTZcxxoc8HCxucutCbgGkyYr0esaxw+Ryp59dPEq9NhSsTKZyRKmRqLVXMBF5QhS
	uHUxX/ttq8MSgPhhrcSDLC7QqcbhRtkVeKmb39PcCxiIEqnK4FcVOVQxCk4IoNntV9NgGBzxsnc
	+qhweAinXUFmuyjM/mD943dEjHShpQUbVwvusVY/QKCfgaZew4ibkSnQgBsSsmgi7lJV93IpMRD
	x/8wX2UDSzUtd6Niy39v7VXmdqOt8cX2GvyE2cr23T8/yMF+UbaLfjT1Erv7n4NxU7sua015saq
	fgfNyNPBeb9TpuezkIFuV3EJfVO+bK5T5Kdvl3WM+zwnu5hvWUKsKlDHpriQ7vVA5Z/XNOic7Ma
	edOu5cTJuhIgTHw5YW10UvgpUN0ypU3RLdtxiAWbK/zb5XD+NQP4stubBSD2ylhJ47qK+UycExU
	NkKz1z71Ejh9YsjtPPWB2m5Xf/9C8+Mn8B0y/Lfshgd+OYSIZ/HZXUZLmmqZTpNHUYErfmX2aJz
	DBrNLcs6IzLdP9PxnQZkBWcJgzLkR7Ao4OYQLXFh5sro7UR1xJM7CSOxZ4XfQTxB/e8L/gunRiA
	I4CnyyNbcqDQsi3e+sa6SPaQ6frXmuI4HxIK/LR3mQqWx9hpYzq8oAI2TvlxjtG9Ih+OmhRCXV5
	MUxuLkBYLFwFZxd2YQSOCApvPTz38Ma3XUWimLgU0HtmwrlHY+i0MsZ0=
X-Received: by 2002:a05:6512:2250:b0:5c0:62:7fe7 with SMTP id 2adb3069b0e04-5c54dd50a1emr792362e87.43.1797428053364;
        Wed, 16 Dec 2026 05:34:13 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9df373493sm6228921fa.37.2026.12.16.05.34.12
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:34:13 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ] avrcp: Fix byte order of Addressed Player Changed notification
Date: Wed, 16 Dec 2026 14:34:12 +0100
Message-ID: <20261216133412.4002086-1-asbjorn@hanafjedle.net>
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

The CHANGED response to an Addressed Player Changed registration copied
the player id and UID counter in host byte order, where AVRCP sends them
big endian (as the INTERIM response, which uses bt_put_be16, does). After
SetAddressedPlayer(2) a car got PlayerID 0x0200 back, took it for another
player and showed no metadata of the one that plays.

Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index 8e60ca670..1620fb51b 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -816,8 +816,8 @@ void avrcp_player_event(struct avrcp_player *player, uint8_t id,
 		break;
 	case AVRCP_EVENT_ADDRESSED_PLAYER_CHANGED:
 		size = 5;
-		memcpy(&pdu->params[1], &player->id, sizeof(uint16_t));
-		memcpy(&pdu->params[3], &player->uid_counter, sizeof(uint16_t));
+		bt_put_be16(player->id, &pdu->params[1]);
+		bt_put_be16(player->uid_counter, &pdu->params[3]);
 		break;
 	case AVRCP_EVENT_AVAILABLE_PLAYERS_CHANGED:
 		size = 1;
-- 
2.53.0

