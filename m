Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898757;
	b=3EtnRuHkVBEx/ufEEZgXeDVMzsTEcpwM8loT5FJPP0yHKCHlIeQZfNfMv6BjQ2dDDA4J
	 +wpF2yb9ov7DcuDGwh3RvuDxy2mdBpV4YYp/aPjbAP7QnpCyVmyUlGOTNGg9DwXm2KBMp
	 RltOMAOVZ1FrY1fAKXSGrp9RoL5WBzXLjV8IoYlYyrdKEb1ksFkKTCq7CzVcu5mNCXTs/
	 hUO7N+ejJECl1p1eFkMlHCQFyEkwqu7N1v3rIWOHq8FqS1g/J2pWQLg8LOqyznP0SOdoo
	 ChP6pUt+qLTtTE68Njo7EMRx9N4O1jCOj6E+Qv1jg9mQCDS5zjlS4QGGZb9rITH38AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9I0Y/Fz00U/JfLIJYFe8trRkD9P+BbO9baVK1YGIO5k=;
	b=mWfDF3I4Ri1v/8BGk/klqwhEP8XPH/rRoXSKWaUQf91Ljjz9KnDyhGF8jqyN0vyDa3dd
	 Uuf5PR0rRo6piHhE2Ud0fapMXCG5RpVKoAVC88suOSpJtzdwlPZWd+z5hzPQeAMzRuYT1
	 +gZ7/bCoSUmXlDOqsa7M8mkkR6tUZ4m6+6S99qvay/cH33bq387h1BFrLFahKmHulrN4M
	 JcfH5oYXJ4CHKJQ1mNXdsGDiYIYj4ILfZ4KXGgbkFpOk5zqi+d+mvyytuZmVnhXgcwtuQ
	 XJWP6bhVuAjPvOFx083WgMz92ih07Z0sE75bQ7KrUCGS+oWmsfOJJvKxF3K7/C6WXnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=j9SlY17K;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA8D606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA8D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=j9SlY17K
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so14365075e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898756; x=1797503556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9I0Y/Fz00U/JfLIJYFe8trRkD9P+BbO9baVK1YGIO5k=;
        b=j9SlY17Kf0MFzJ0L2aCZI/C6ASTb0evCYYG37N+BsejqqNOsK/HbgAEBcf+EYFXyqV
         E8Q6niELBKnlyQOhVxGF8sM7yhXIyR65qI3/wJBg4Nvusmjpcuffha8VysbmsvHvgitH
         pbQT2aNdQpK8wXPapoA7eBA2HOKzIIypcHKq0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898756; x=1797503556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9I0Y/Fz00U/JfLIJYFe8trRkD9P+BbO9baVK1YGIO5k=;
        b=Pmqb/0GB5/M4UJvJkGaUTaKweAA/8maORDNV5CJbCTtw0KcZdXs7US9cFvGSDwSW9w
         4QZklDBvAeYDXoNC0WLgWvcMOZkWKVBwbTH3uMKIOffQk99hKnZ0R7L//batv7hNDcVS
         OF+z0KaroTwh7MFdMzJbGlcsuVtH91zXNt2jKcUWYPGcNCXUTTRBWSbfGePPbai7Qt+1
         XXVaXy2MVRVd/JtAJmD15BLMuqnsfHFam8oUGUQSJVaYBAnisQiKWcUQnV797De+XJVr
         e+yN7iIvfX97KrQIC7MkIwXXc4mG9ANoZkDT9D7uCrAihX9fil7Nx+InWOnmHvjyNzsH
         tDzQ==
X-Gm-Message-State: APuU4Z9PKnekBRooMOHscJvIdy6cH+ukxqxLoMbvwtgMwrZl5khRopo6
	ITTcouzJvpj4AOQj6IblNmRtoHjD4Uc65MM4n0mTcJcfsYuBbZsWf19KZZ5ij7UEt+AKNFUdHx8
	/rBNDYR4=
X-Gm-Gg: AZFdTZd6IyqwdhAnxtpTdflKd7NNQIC4eAyjk54UqSVmmZx+16nvEMvvBOQR5P/Ng7k
	k0thUnHmu9qPKVziFYxU4XT0Db/tA9kR0+1MC+VHus+kYohKf1reXMzZVPxKPRMXs15wImuUj6r
	ZnmFyQyk2sjrQARxAiSwJLWCF+2MUhkSkvoH4Cx4j733Eco5HmnnMHO8rzrCHUHGOnpchVG+x44
	Qxh71WRcWKfUr/9WN6jzzqY9AwKNwksJKbODk/NoQczwyF55pOwkeSU3k9Ohjseh3N72g0LoLg2
	H8id6saEUuGvKwAcrKKapzrR6G3VKydzmZh6U36HAyZ9U7lnotoD+rEyyiUUklIxX6nX5Tdustz
	qDvYwJEKGqz9ZF43J2Cyj7XUjjAx77Zrc8NjcSuVLpmJkG9svPk+hyNCpPNJTuACmJFmY+hxWmz
	Lq2TSemZEjQ8pXlfIAuBfIhePFrF8cRoLolT31K9yLWUohQrHzl+/CGiekpRbsvTR/3g+H4h0JM
	Gp1MPmtl15/snNHxK02zFZPfnAPIUagbXJ5+r5BkKr/vDyz7MDPdczFOAS2b24gU2vqstA46T4r
	uz1BeRD0YRY7rFlJQk380/L1S5VnJZAfQw5m3i0Y/KA+/xYPkA==
X-Received: by 2002:a05:600d:8:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bc0ed408dfmr77550215e9.10.1796898755935;
        Thu, 10 Dec 2026 02:32:35 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:35 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 06/10] player: Fix crash on Search in a folder whose name has a space
Date: Thu, 10 Dec 2026 11:32:20 +0100
Message-ID: <20261210103224.491173-7-simon.mikuda@streamunlimited.com>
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

The search folder object path is made from the name of the folder
searched, e.g. /Filesystem/My Music/search. A name with characters an
object path cannot have, such as a space, fails to register, and
media_player_search_complete() dereferences the NULL item.

To reproduce, browse a target with a folder named "My Music", change to
it and call Search:

  media_player_create_subfolder() /Filesystem/My Music/search
  media_folder_create_item() D-Bus failed to register
      org.bluez.MediaItem1 on
      /org/bluez/hci0/dev_00_AA_01_01_00_42/avrcp/player0/Filesystem/My
      Music/search path
  Program terminated with signal SIGSEGV, Segmentation fault.
  #0  dbus_message_iter_append_basic () from libdbus-1.so.3
  #1  dbus_message_append_args_valist () from libdbus-1.so.3
  #2  g_dbus_create_reply_valist (...) at gdbus/object.c:1572
  #3  g_dbus_create_reply (...) at gdbus/object.c:1587
  #4  media_player_search_complete (mp=..., ret=2) at
      profiles/audio/player.c:741
  #5  avrcp_search_rsp (...) at profiles/audio/avrcp.c:4460
  #6  browsing_response (...) at profiles/audio/avctp.c:964

Replace those characters with '_' in the object path of a folder named
by its path, as the search folder and the folders of the browsed player
are, and fail the search if the folder still cannot be created.

Fixes: 0a232a434d4b ("audio/player: Add implementation of MediaFolder.Search")
Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/player.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/profiles/audio/player.c b/profiles/audio/player.c
index 4c94dcab4..bfc51ac4b 100644
--- a/profiles/audio/player.c
+++ b/profiles/audio/player.c
@@ -730,8 +730,17 @@ void media_player_search_complete(struct media_player *mp, int ret)
 	}
 
 	if (search == NULL) {
+		struct media_item *item;
+
+		item = media_player_create_subfolder(mp, "search", 0);
+		if (item == NULL) {
+			reply = btd_error_failed(mp->msg,
+					"Unable to create search folder");
+			goto done;
+		}
+
 		search = g_new0(struct media_folder, 1);
-		search->item = media_player_create_subfolder(mp, "search", 0);
+		search->item = item;
 		mp->search = search;
 		mp->folders = g_slist_prepend(mp->folders, search);
 	}
@@ -1890,11 +1899,16 @@ static struct media_item *media_folder_create_item(struct media_player *mp,
 	item->player = mp;
 	item->uid = uid;
 
-	if (!uid && name[0] == '/')
+	if (!uid && name[0] == '/') {
 		item->path = g_strdup_printf("%s%s", mp->path, name);
-	else
+
+		/* Replace what a D-Bus object path cannot have with '_' */
+		g_strcanon(item->path + strlen(mp->path), G_CSET_A_2_Z
+					G_CSET_a_2_z G_CSET_DIGITS "_/", '_');
+	} else {
 		item->path = g_strdup_printf("%s/item%" PRIu64 "",
 						folder->item->path, uid);
+	}
 
 	item->name = g_strdup(name);
 	item->type = type;
-- 
2.43.0

