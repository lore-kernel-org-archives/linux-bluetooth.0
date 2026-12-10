Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898762;
	b=5cITV7l0k6E3gSnOV9FTgXGY2bM8HcpmPfYKSAOM0UoJGnv9PY4ymp4mBiQoRg5tlNCG
	 1/Bmtk1ghK5dijNTtoGr1WwXcNZZ1VSgKQwMIHAZXbs8vcKEV5dP5QGxLDVj5yLMJgO9R
	 D2yVbGLR2fMy9l6rIXfZPWN3/Wq/3mWT+AAJFL6EDlqT5V12WGrFsBQKfnb8vJ+eOYsC/
	 lpmhB2YOEGj/HCuvBbdh7GFNYXgI/bdEJhEHKo8x1t5RxW4auTWyUTMGS4iSRkWB4JGvw
	 Jo/52Uo87s8SxjdXXpIDd99ENRdoC103UWkrfTIAZDBOq1d2eNauBDzRV/8x/fcbYtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lpI5sdjNNELC66nEWFczL9aM7GGgky1ZCN22mO1d7jc=;
	b=CflYnAMbim3hDxV0BFL32K0/zZbFsSd3flN2IQ9OxtPNrDtRCuSnUsko6QXrzceEpX1G
	 EOwAZtdinbxL727laM8C2mS4PxYrWAvRtxiOgDnRex3m5AFFk0HnKUJrt/Jb/+itd77XE
	 BMZMfEnmSQyVDfknnKwo4BTN8qG8qwWyiarEh3apggINJsgMQMMt4LvkKhagifCSj2VoW
	 QpBpHuqwAFFESIwrfxMakzP13zhokOkHHjR1s1LQ/lbjXijXxHUBm0objkNAp7Ggx4e8N
	 c90lWKn4yOQmnL9k1likYIM2U1/wuUvgVnVeyN12VWOp+fKOuOzD7GXnTx/jpx377pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=eT8ZjVlF;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBFB606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=eT8ZjVlF
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1696416f8f.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898761; x=1797503561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpI5sdjNNELC66nEWFczL9aM7GGgky1ZCN22mO1d7jc=;
        b=eT8ZjVlF4hoBwJfN3eOtdG527ACvm8Or28OO47FxmQ4jEjquCYJT+kF6pHBHN6zvNC
         jQOupIk6HSOKzPsofN+0yf2xjoPraOytr+H0rS6Mux/Uy50b2zHffgRvzX1O3KJQKiaP
         3fm0kguYgkc5uhs22W10zjLRI2YjfUmNvpE9g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898761; x=1797503561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lpI5sdjNNELC66nEWFczL9aM7GGgky1ZCN22mO1d7jc=;
        b=qUfMzHORj9etDUIAEoKPjkLUGmp4P8Q9b4VJaPvoLyZ6lPGg+T9BKb13MTVEMw/KfE
         XtK7IJ2gJGjqVo6Q0slX0sMItUJpWMusDehhK6G+P+aw/FkHP1K9XovtJesfAssdroj0
         mBhuRvQYVGFtS3Ugxz7RqifgE/fvdOJTdB/eSjDNhjbzTxNMCRg3/f5DWRiYWo8dnRhu
         ahQ4lAGlyCKCKuTND53o4r9AU3kAqWstYQbsi1Ab7K7EpHuRSSPfQ8f+Bjuv7cgshrfZ
         zw72N3oLfk0dq6wenOewVJLamu3rqC4/+RDIzJqp17RP2E3a+G4x9hEqqdI+yyeULfYX
         TQxQ==
X-Gm-Message-State: AB4q+uG0BRbnlXhK28bftxtKc0YiRMH4VICLzAs66l4+hBygo7ua5frW
	u3JiqsSwOJzTWp0c03GrU9JQ4cTzQ0tZGHXQlUIgEEXuMkafQDy1l7BD4cFtTcsnde1IKvX496K
	mga7G/tA=
X-Gm-Gg: AZFdTZeFPFaC29+DeIlOjgPdPgv9L2fkY9QUBySru1FYZoocOjdmVL3DtcJc8D83yrc
	evH+4Ms5fIpVegS2mYi4Ng3rURGsSSLZIvptEMl8Ds9mCxlQl7/wDS57zW6bvs5Cr6wmNAJjqH7
	aaS+CcvJ5LPaAs9RWzBg5PP/St35H527gxWlJjuMwKrDYZ5LRMgcV1MEO7t1p3Zo7gial9PCeGB
	++28/msJTaPz2T+rlo7RI6s4hEBg6zBDVKmGODum9B/yE3pyczZs0D6tjf8YVs7zeYeWaiq7CqB
	tb8g5JXORtm4NkW3JzCjJT+ifGZpCN+h3hXwPrKBAVjJ1DhsTJq6qdtGSFi7bWqQX7RhVLBjdZq
	SVxL24anawt/YJo/qHn3owv//879OIsczsAviNGB8DgWA4m5EwTI+CJNSHqaEN5EkK4kQZkTC/K
	L3hB70/WW6obwHNgE42nsBk358czEG3PD5BiJ1F/6nuRGdtZ1j1NAvOEZcLXVQ607UWXTOw5A2M
	l8gCRMYjJ6vaiUIILHP8+hAV45tb/wKKIvcLU15qAiATX9RtbVqARFXygpKv3CTiK1mZ1dZkgYJ
	pT7RQXva6QU8AGQg0rw4n8YkSo6X3Y3//bQxwcencfFn7V64Ww==
X-Received: by 2002:adf:e0c4:0:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4e04d71b6f3mr7698818f8f.56.1796898760900;
        Thu, 10 Dec 2026 02:32:40 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:39 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 10/10] player: Fix Now Playing NumberOfItems when its content changes
Date: Thu, 10 Dec 2026 11:32:24 +0100
Message-ID: <20261210103224.491173-11-simon.mikuda@streamunlimited.com>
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

When the target reports that Now Playing changed
(NOW_PLAYING_CONTENT_CHANGED), bluetoothd drops the listed items but
keeps the old NumberOfItems, and ListItems asks the target for only that
many items. So if the list grows while the client stays in Now Playing,
ListItems still returns only as many items as before.

To reproduce, list the 2 items of Now Playing, let the target add 3
items, and list Now Playing again:

  btmon: EventID: 0x09 (EVENT_NOW_PLAYING_CONTENT_CHANGED)
  avrcp_now_playing_changed() NowPlaying changed
  bluetoothd: profiles/audio/player.c:get_items() 2
  btmon: AVRCP: GetFolderItems: len 0x0022
  btmon: Scope: 0x03 (Now Playing)
  btmon: StartItem: 0x00000000 (0)
  btmon: EndItem: 0x00000001 (1)
  avrcp_list_items_rsp() start 0 end 1 items 2 total 2

Only the 2 items listed before are listed again.

When Now Playing changes, reset NumberOfItems to 0 (unknown), so that
ListItems asks for all items until the target reports the new number,
and request the number again if Now Playing is the current folder.

Fixes: 671f370a8e34 ("audio/player: Clear playlist on Now Playing Changed AVRCP event")
Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/player.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/profiles/audio/player.c b/profiles/audio/player.c
index 9802e52bb..e1458dfb8 100644
--- a/profiles/audio/player.c
+++ b/profiles/audio/player.c
@@ -2065,9 +2065,25 @@ struct media_item *media_player_set_playlist_item(struct media_player *mp,
 
 void media_player_clear_playlist(struct media_player *mp)
 {
+	struct player_callback *cb = mp->cb;
+
 	if (mp->playlist) {
 		g_slist_free_full(mp->playlist->items, media_item_destroy);
 		mp->playlist->items = NULL;
+
+		/* Unknown until the target reports it again */
+		mp->playlist->number_of_items = 0;
+	}
+
+	if (mp->playlist && mp->scope == mp->playlist) {
+		g_dbus_emit_property_changed(btd_get_dbus_connection(),
+						mp->path,
+						MEDIA_FOLDER_INTERFACE,
+						"NumberOfItems");
+
+		if (cb->cbs->total_items)
+			cb->cbs->total_items(mp, mp->scope->item->name,
+							cb->user_data);
 	}
 
 	g_dbus_emit_property_changed(btd_get_dbus_connection(), mp->path,
-- 
2.43.0

