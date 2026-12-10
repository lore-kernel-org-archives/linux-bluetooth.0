Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898756;
	b=O9XaC8BEiOwU9J68cNaVbC0YPMgQNVy8fnlTVpKWIdStppOnXUa/T7dinNDGPa5/+xwh
	 xIXNAs9DeRooB3gr25CqPjnG3oUQCYLCC4+9AZ5hjSSNiD6+70MhLW90ulI+TvbseXrnZ
	 cX62nVfNStaornIj8LrRWroVpH0fYu6kGJvvYjGGvr897NsptVY0683XSQw40LvH82cM1
	 hBnVWlOzSZjHiWsjtQigsd0bbqFiNtKe8+ngR8aXV9gFs7c4Xdeh4FF8qsO6buJBI5iyT
	 ncGI7WXs3Y/k3EQ2oYIajY5jH/aNcS6OntF7xkJryM3DRaVm5dF2R9qfHmVGju7McdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EfFORD2GnvA5jcWHYI5gDqqUsicH2ZwcKhW/UsZ4qL8=;
	b=AFoL5NRxwTchdcfQf/r0Ywc/krmnrfT+054XXEuHkEkD7qYrSYqh89VHBRwYvU6JcXgr
	 vDq2h6lKQ/hYP+WnpbJhWIksjCy++LOlA/lejRmM39loJoepdEVvOcthoO65tAzWbgN7b
	 6/9rahlwtFsC3vXu1ahk+lpnNxeLuaq9RKxuPcyKI63JpucAJWoS8eEH3JTdZ8f+jAXOT
	 ScX40O1qj+wDfBmhB8ZsNx+/9cOX5ACnqxIgQT2ngLT1N6NIQ2kVtDkSn2kvGur6Fi2dD
	 bZoJZ3PFKVRYoPVDecrWKWE7jzFfWsY/WQrE/PwDUw3w7ej1p15y1pruy/53YLViJ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=O+0ntkEC;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57656606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57656606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=O+0ntkEC
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso1834934f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898755; x=1797503555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfFORD2GnvA5jcWHYI5gDqqUsicH2ZwcKhW/UsZ4qL8=;
        b=O+0ntkEC6mrEHpPveBx4/ZIoLCfVS8Tku2xSOZjqyF9kGEi1yhDe8GYF/MvdR4cOrG
         7hAD3Gt+uKrfq/Y/Ha2c6+bs7aqAMlAHWiJ7u6VHGzfleD6gOjvTmiFo8rwdjpOW2KfR
         I46j6pqvIWkR2fKtJagD1mkrJ7ZQEw2DxN6Mc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898755; x=1797503555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfFORD2GnvA5jcWHYI5gDqqUsicH2ZwcKhW/UsZ4qL8=;
        b=WXYkKmnNKnN8Hctat8wFGZasSSvUcjO3InBxbpKpjOUXXrGsX03DrKBKt/tq7NJkwp
         W0/pgymgnxCMwcsUZuClgy21WRhptUkTxam6X2nc/jBSF7zTnzvQi+/0XHLkgXoy9NQ0
         2gaUxu+IQIoeKJKxv5TNRcZ6/qIzHKhaXmFfftSXiIUS0ndwEJayCvf2GBKRUGSTSy4Z
         n+OdnXoITelJhwcNc9DBplz4cOpG3TNO2WrH84rwwAnAtaRi5QS3Go7uPb9aFjr/NJaF
         TsMWf3l7bwVtLjKc1DlxxbYlu3Bk1bFJ6Pv6puLMzyhQ1sseIuwpBBmc/lhJp7m3FZ72
         m2kQ==
X-Gm-Message-State: AB4q+uGYJ50EUi45VL/EDvUTtvJSLe2ONsLxWPE+IhZ0UXAoU2b/U5gA
	cUzcDFMrp1gCrBuoYe9N1TvR8Oi4rvhLiAGCvghHW+GP8q4kv4JTgx2VyM3t/F2qrZdlVWESrGu
	+SRmAXs0=
X-Gm-Gg: AZFdTZdXquNeMIqg5JxuAcMbQSthAYSLP0EfOPSjkYZPgIF3MNOb5wWCty/lUxamsWp
	bg+b7JDbY53Rj+XzKzvsdOKCYtbQ03KwVnnerektBAy8KKsOyHdJZ93cOC5oVyaEgIUPZoYILff
	zYxriHAMJK2YAbhGaO9Ue14vGZPhYwxfwYM2V1sa5vKxhXAluiwwP/eOxB0tU/6aw+HdOP6s+qZ
	4AaRfl2aW5wq/KfiBIlR8i3JayNcKs+aE6QqWT/CrtMIiESAwF7KzSXBvY2F4JWMX/JVFPtJ5/8
	i0IQO1mKw556j1YbeScy7iAsQwc7tSRkOHA16uacsTlsTuTBnik2GpkFIOsBX3n48swakIk06aE
	IAjGcaXbQPHluvKYDVswiWxffd5aFRByJxeiAgG24uuS8ZB7XzEkB3tyuSNHrRw0SUduqWze+8m
	zRvY5RiPeD9b6Ub96M6uyzGsJUoFscRwxMgd9+fNFQRSf8+qZ7/Hkd9PQd2yJX7xpsRX445533T
	c8WkGgnsGZuWf5CxbvueD1auX94cqbBnA2rsYyLNf7qrMVU6hYMM5GlZbR3ggN2bkND2yv4XA4K
	4CY7oZ+yptfqhGSJcIwnHXbCk7Oqq2z79TNaAX+8IPvDCvGEtg==
X-Received: by 2002:a05:6000:2083:b0:4a7:c7bb:5291 with SMTP id ffacd0b85a97d-4e04adeb51dmr10093142f8f.19.1796898754653;
        Thu, 10 Dec 2026 02:32:34 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:34 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 03/10] avrcp: Fix byte order of ADDRESSED_PLAYER_CHANGED notification
Date: Thu, 10 Dec 2026 11:32:17 +0100
Message-ID: <20261210103224.491173-4-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
References: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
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

The Player Id and UID Counter of the CHANGED response were copied in
host byte order, so on a little endian host player 1 is announced as
player 256. The interim response already sends them in big endian.

To reproduce, register for EVENT_ADDRESSED_PLAYER_CHANGED and send
SetAddressedPlayer for player 1:

  AV/C: Interim  AVRCP: RegisterNotification  EventID: 0x0b
      (EVENT_ADDRESSED_PLAYER_CHANGED)
  btmon:         PlayerID: 0x0001 (1)
  btmon: AV/C: Control  AVRCP: SetAddressedPlayer pt Single len 0x0002
  btmon:         PlayerID: 0x0001 (1)
  btmon: AV/C: Changed  AVRCP: RegisterNotification pt Single len 0x0005
  btmon:         EventID: 0x0b (EVENT_ADDRESSED_PLAYER_CHANGED)
  btmon:         PlayerID: 0x0100 (256)

Fixes: 4827d6b61fd4 ("audio/avrcp: Add Set Addressed Player support")
Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index 378b5350d..bba5a9c1c 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -816,8 +816,8 @@ void avrcp_player_event(struct avrcp_player *player, uint8_t id,
 		break;
 	case AVRCP_EVENT_ADDRESSED_PLAYER_CHANGED:
 		size = 5;
-		memcpy(&pdu->params[1], &player->id, sizeof(uint16_t));
-		memcpy(&pdu->params[3], &player->uid_counter, sizeof(uint16_t));
+		put_be16(player->id, &pdu->params[1]);
+		put_be16(player->uid_counter, &pdu->params[3]);
 		break;
 	case AVRCP_EVENT_AVAILABLE_PLAYERS_CHANGED:
 		size = 1;
-- 
2.43.0

