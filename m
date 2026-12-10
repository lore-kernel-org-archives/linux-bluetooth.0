Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898757;
	b=tWcZURtZS3KaggVOUkH1RG2Zbm8Exvy0gwXXFyyRhQWgLql3eJn/qv9agTQffhPghlhN
	 axWTgM54QSvFDVTDp5lzDBi1+rTsik1ebYgbSR+aT+38LJp7Gj6smObBpRsDm5iZP1SJ1
	 puw2a3lyrtVRBgi2OojDFC+FH/XmIZw+csbxZhLI86lpPKn4iZOkBPOQD+x2yNyMp+T21
	 vJa7lgHK4P0brvDdb4/9SVcIurrIKzcq+Mf9NDsqEY/q12PHRka0XFQIufpI/4rDtH/f5
	 qbo+bSZQF/C3rdAQKJwmQDOMRfxGT9IKMs651CC21RrlM6RcNeKuxFe5r4Ge6VfMrYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AxBxH8rdqCULa2IfnpElUqjMGE0+4XKOvpGoAhxnXZs=;
	b=azVXlX+I+ftjIsCtRvSsPnqyR8QBolTOIdBr7VRZI+fv5VDlfiR2CyX/yogLGhLE8tot
	 4JM1ryFtMivzqgUr5kAferPVia8HNHY/hLwDPdeQrI6RAqzoyVvM6y6d1LUiDPWonm80/
	 hN5uPsZOgL5J6j5RmJkw0dvc6ieYt8W6IMKufd+u4xGk9BZzvmNkas81mGE/MLgyYHqBe
	 Vr+mvuPd5MZEzvWICUdD0ALFuwmIrrbnJWsmiLtwIIlcA5SriT1W6I4eDWTGDXZQSOEC4
	 UYGFA3YzBlQ4C4i/B2cd7yXw1AGJrg5zKg0pAUKiFag4wRh90e75+NLJiOlxJg1F9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=sLBjvIeS;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22394606A682
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22394606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=sLBjvIeS
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so4375625e9.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898755; x=1797503555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AxBxH8rdqCULa2IfnpElUqjMGE0+4XKOvpGoAhxnXZs=;
        b=sLBjvIeSBlScLoPtF+wqVY/IT53ywjK8dgAgNpba5oKuhXllzS95BQJWY3ojyBZr3W
         wGbZqMJs6Mmt9D9zxcBMtxPW3R6JIq7batubjX93VqvvC1UM6d2JqeF7kSUYiSJV67W1
         urrNFeNSE5/MufGWNpdmsM5YyFkQEmNS3D+2I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898755; x=1797503555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AxBxH8rdqCULa2IfnpElUqjMGE0+4XKOvpGoAhxnXZs=;
        b=Aepj0NzKwQ2/HGwoUNhQvWxhf1f6MPPUqrY+Da2L2NvKaJfnTc9vSdzzA8eYoMu2Nn
         ANVTiJOW27yNAdgdh9R9HqYFP3w+nv5eZUwnUBdJ1iebWpsbEagNOuEXRBPD0o9Ns+sh
         9zyhyaST9nCMHPxdwFxGG3TfSSneqWx8yRO5quSlwpyreFboiBgcD4EVpmP0uLLr1CEc
         wSTMvp7P9LiG7602MvchP6l/Y44VdF6TUIdiRGLks3tfv/HFyca1QhKHnZ0h3YZ98Thf
         sT2fd/uWCTGC+WFxyJcqC0raCg5LMgnwfqfl3k055iJAEOOrs2U2088SZ//rrCNbimRr
         qozg==
X-Gm-Message-State: APuU4Z/XDKm2pDrGZ829d6PrJwYoRQGLrCnghpQ3BzKlnQohpYfa39RT
	BI1UuOgh9etvyfdoGbgfhsonatzXzshJ+fprs1aG/NNG1c061/vRbLGvFoLBLwwXezaPPPL83He
	k260twp8=
X-Gm-Gg: AZFdTZf2Xd/W5DgBqcK8ApoB+OErxA2JqgUcpuL1hh2lpyybUNs5j1oJbezGqMMr3jW
	c9BQzSULNReoibLqM/BNcViUu5ckxT11eJNpC9/6ZmuovqhQ88D4Cd9S5xt3piDhqIZZz7k2q3z
	1dfolJnUPRgKpgzQDYXz46jw4ZkxsVJx8AguBKXxmR1X9lIawAW47yRrmyM86A6zAWdRvy6F9H+
	Si7UTaQGT8yBUiVJ97YAr+i3pnd/izKJ8WEXJz2xYo31wjHecM1faTMYOkhC/3WJNEukm0v5ujz
	9lnyO92tfQiQjbhBdESu3iAwrZRCsrdHL0o6l38gLFc3RK054iXEcJ6iUHbj34IRAAPLtdqAVFq
	s51nodAh15yX/ZPxnTvvfvX3DEyAqTmRAQGcKr260SHVXfNSyeHWF3Vatoc537OLbZ9YY8ByuL4
	F0Bx3Z/8RpWI5+4FTIKV2H/SMkyN37JGWq4ywzdnuKoMtVUGH9QhDfLtLkNEzXEHrJYVuOHkYd8
	dnct4QGsdZbpvof4hcmuM9Rpzh8QRVXqz9tAop4fFJJT/+cuOhCVT4LqvWSNETwnMz1fmu2x6RJ
	vWa+V5JcnubQTePuZnJXvKrY994c/GNrCXpTFoJcA7/1o8Rt3XP23Dkgdlo983bGgNX1q5M=
X-Received: by 2002:a05:600c:6388:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc0ed27e1cmr105927805e9.11.1796898755507;
        Thu, 10 Dec 2026 02:32:35 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:35 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 05/10] avrcp: Fix not browsing a player addressed before it was listed
Date: Thu, 10 Dec 2026 11:32:19 +0100
Message-ID: <20261210103224.491173-6-simon.mikuda@streamunlimited.com>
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

SetBrowsedPlayer is sent for a browsable player from the player list
only if the player is addressed. But ADDRESSED_PLAYER_CHANGED does not
mark the player addressed when its id is already the id of the current
player: the player 0 of a target that has no player at connection, or
a player whose id was taken from the player list. Neither that
notification nor the SetAddressedPlayer response sends SetBrowsedPlayer,
so the player never gets the MediaFolder1 interface.

To reproduce, connect AVRCP to a target without a player, then register
a browsable player on the target. The controller gets the player from
the list as browsable, but never browses it:

  btmon: EventID: 0x0a (EVENT_AVAILABLE_PLAYERS_CHANGED)
  btmon: AVRCP: GetFolderItems: len 0x000a
  btmon: Scope: 0x00 (Media Player List)
  btmon: AVRCP: GetFolderItems: len 0x003a
  btmon: PlayerID: 0x0001 (1)
  btmon: Browsing
  btmon: Name: BlueZ Browsable Player
  bluetoothd: profiles/audio/player.c:media_player_set_browsable() true
  media_player_set_name() BlueZ Browsable Player

and no SetBrowsedPlayer follows.

Mark the player addressed also in that case, and send SetBrowsedPlayer
once the player is addressed.

Fixes: 39a62aaa29b8 ("audio/avrcp: Don't send SetBrowsedPlayer if player is not browsable")
Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index c76014788..b81a4dc7e 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -357,6 +357,8 @@ static const uint32_t company_ids[] = {
 static void avrcp_register_notification(struct avrcp *session, uint8_t event);
 static GList *player_list_settings(struct avrcp_player *player);
 static void avrcp_get_play_status(struct avrcp *session);
+static void set_browsed_player(struct avrcp *session,
+					struct avrcp_player *player);
 
 static void avrcp_browsing_record(sdp_record_t *record, sdp_data_t *version)
 {
@@ -3076,6 +3078,7 @@ static gboolean avrcp_set_addressed_player_rsp(struct avctp *conn, uint8_t code,
 		return FALSE;
 
 	player->addressed = true;
+	set_browsed_player(session, player);
 
 	return FALSE;
 }
@@ -3995,8 +3998,11 @@ static void avrcp_addressed_player_changed(struct avrcp *session,
 	struct avrcp_player *player = session->controller->player;
 	uint16_t id = get_be16(&pdu->params[1]);
 
-	if (player != NULL && player->id == id)
+	if (player != NULL && player->id == id) {
+		player->addressed = true;
+		set_browsed_player(session, player);
 		return;
+	}
 
 	player = find_ct_player(session, id);
 	if (player == NULL) {
-- 
2.43.0

