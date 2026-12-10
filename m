Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898759;
	b=JAzq7HB5+27C0h6gdNm6hT68YOFYHXPPgiikmSfXtkML2sof1a5RxTAcXeTF+1kY2oXZ
	 oVPaJ0EknjavFR0OR6+z+Q1jdeuTS5xYaZCTESHalXY1xqffXewgnw6hbaa5BW9LuTMqM
	 uWiSh8YmHH0kMcqqtx+ywBORn7qIczh7ii1+bthnsyxCFMO5xtjgloLB3g+d5d9TugNfd
	 VdmRBWUVKJMr79yh2Oe+2CXhiJdhQn1qBKRSt+cnDye4quHzO3BgJCKbqHrqlXRDSCq5T
	 ye5g8sESdigUrN9i7gD1Utq8mrMS/ofteoamlG0TNzwhkh/AqSsWGkOqomSdQfNKnWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D7nno6EUUypUkbRmfVbiDkPklRoxlIfwDjf3nWt/PH0=;
	b=RFQtwX/QHwonO9q/2uJql/SzRvgmv+zkxsqFfZA+23cgmuy6NfM7QoeosspV2SzTv5RT
	 7lIrhuiQcNB1Ts7zQcFTPHkFDyZBsu73HF7VEpNe/T0lfJC+X1EiXFzzA+pnyYr5HjsOL
	 1DUrKVUeY5heDJrkvyqDfsM2p9piR+4MuFqTtDTu1Q4vvblyc5OpMaPN8TE40MBJ++vsC
	 toOMG+5hQHdJPgFBKRZMrkz+tUf2dI/DLPbQdy9CjElucR8yw/KA4AdiAzKUIKP9WEYS2
	 sYAiOJvywHDXmOrCIYvsqkpNZCL6ciTf9lmUfSTySLFqQWIgE6/J+t2hMxXtKxzyKJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=eXW6izVq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE435606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE435606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=eXW6izVq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso14466155e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898757; x=1797503557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7nno6EUUypUkbRmfVbiDkPklRoxlIfwDjf3nWt/PH0=;
        b=eXW6izVqC+tXZpLHoAgXgXAUmCwRQSQF9YiJmcCeONL1SEMn77VVVsqtUw1uXo47Gz
         TJheGE5IgXqX34vXRSBwazPg2BJlE3LSA9Wu2XBOQXcG8bdwZeWJp6K5Aror6iyXCUiv
         4VP/fZ+IoXSAi8DJ6vXYefQkvuWU2u/U+6Vq4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898757; x=1797503557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7nno6EUUypUkbRmfVbiDkPklRoxlIfwDjf3nWt/PH0=;
        b=OIwePaqh2cg4YUch2LmPRUYwOTZbL+gydesNHDdyQqknqcZY03wb4IJ6wv/q1/QgXc
         F+PrUxRrLeIiCj9xk6HqT1/ZiqDNbffWKs3Q+pCus4zlEuHbCS4Zuc+FIXdo6GAa2XU4
         I5RkB9ft49npLzj0+cpCj9gedENxHwdViCc0Y0yeSzTx0z1s+MuF57NSVFl7e11YyVXI
         B3voW+s1S5o+nPR/0c0t5YnzwNsRf+vfAsuhCaC3GhlHtjlRruuDOZ2j6zGKf5E85wGx
         8rGFAjdgI3eXzURBN59G3TP3Ki19hBX5+R5jImybbv0DyJjBQdYZp119nxAFhK0RwgIP
         6agA==
X-Gm-Message-State: APuU4Z8ei1fRiawkjZkwxFdFKdZwPcSh1c6uyn98P9P+y9x/aCEaMmXt
	fCJz1wDYxyG6luPNnzpuP+yUYQQk24m9GqTPKLUyz+c49MkDiIyBKtwtUwclGC758JbWuE7C0FI
	xs0EbQHI=
X-Gm-Gg: AZFdTZcQzanyOCT5jmr1muvopfdu5jnEknliUuO3Uk1rzHylv7tRg7WAUfYFoVfX+oG
	UgEZf3MPrMDMJDUjpFpr7LsxC7ZxC6XrVY2dZC/ta5RaYuXzycv4MF1uqL2l38huU3myjnD/49u
	hz6NTzacDMmUoMtp9O9Emqy4xGc/IcaIm00dSnBcfXhkKZ3vPNqc3voDvDu4Jx311VtKj/Qv4Te
	YaRYiCa3/6xitajjKteZSeeSt24FdTjQsIFxW7UkxIpgnslglHlhWBaDvqUFEXsS2h48fFiUzy/
	JQMcZubDPtH6/hsfW0/iLsQtHlMbNWkptmqZ7WXyh7pzFG1qlgc5RRQfZWw1/VQRcYR4F1xR3nu
	vBlczHjRwI7cAI/l4+c6BJ4DnpGtrDf7UPz3/L2FxhMBUPNykdFqBpQPTX7aMK3e49EKzyDsyx1
	3hbFJfK0QMeyaM4Dk5oViYGmeM9JO71+JULd9ylYkrdlMrZLdU2MWNg6EDTSsjwAnSWheAxAcdF
	wt95VTVb5mvT5iuXbL6/pNTTxI11m5dFLUckDNNSnzdTbK/n6dDa4kAdUgjEnhpgbfkxa5bU1FN
	dPvo4wGBEPhoN6V/KeEOaHMgG3gUaSpXkc4ObFbk/vfcNjtMOg==
X-Received: by 2002:a05:600c:198a:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc0ed1d0ecmr98170385e9.19.1796898757182;
        Thu, 10 Dec 2026 02:32:37 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:36 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 07/10] player: Fix missing Name of listed Now Playing items
Date: Thu, 10 Dec 2026 11:32:21 +0100
Message-ID: <20261210103224.491173-8-simon.mikuda@streamunlimited.com>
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

A track change creates the Now Playing item of the new track by its UID
alone, without a name. When the folder is listed afterwards,
media_folder_create_item() finds that item by its UID and returns it as
it is, so the current track, and any track played before, are listed
without a Name.

To reproduce, browse a target with a Now Playing list, change the track
to one of its items, and list Now Playing:

  btmon: AVRCP: GetItemAttributes: len 0x000c
  btmon: Scope: 0x03 (Now Playing)
  btmon: UID: 0x0000000000000002 (2)
  bluetoothd: profiles/audio/player.c:media_player_set_playlist_item() 2
  media_folder_create_item() (null) type audio uid 2
  ...
  btmon: AVRCP: GetFolderItems: len 0x00e5
  btmon: Name: Blue Morning
  btmon: Name: Green Afternoon
  media_folder_create_item() Blue Morning type audio uid 1
  avrcp_list_items_rsp() start 0 end 1 items 2 total 2

Item 2, "Green Afternoon", the current track, is listed without a Name.

Set the name of an existing item when it is listed, and report its
Metadata as changed too when it has none, since the name is then its
Title.

Fixes: b18723a18e8f ("audio/player: Create item on media_player_set_playlist_item")
Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/player.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/profiles/audio/player.c b/profiles/audio/player.c
index bfc51ac4b..07f4d4f78 100644
--- a/profiles/audio/player.c
+++ b/profiles/audio/player.c
@@ -1876,6 +1876,24 @@ void media_item_set_playable(struct media_item *item, bool value)
 					MEDIA_ITEM_INTERFACE, "Playable");
 }
 
+static void media_item_set_name(struct media_item *item, const char *name)
+{
+	if (name == NULL || g_strcmp0(item->name, name) == 0)
+		return;
+
+	g_free(item->name);
+	item->name = g_strdup(name);
+
+	g_dbus_emit_property_changed(btd_get_dbus_connection(), item->path,
+					MEDIA_ITEM_INTERFACE, "Name");
+
+	/* Without metadata, get_metadata() reports the name as Title */
+	if (item->metadata && g_hash_table_size(item->metadata) == 0)
+		g_dbus_emit_property_changed(btd_get_dbus_connection(),
+					item->path, MEDIA_ITEM_INTERFACE,
+					"Metadata");
+}
+
 static struct media_item *media_folder_create_item(struct media_player *mp,
 						struct media_folder *folder,
 						const char *name,
@@ -1886,8 +1904,11 @@ static struct media_item *media_folder_create_item(struct media_player *mp,
 	const char *strtype;
 
 	item = media_folder_find_item(folder, uid);
-	if (item != NULL)
+	if (item != NULL) {
+		/* media_player_set_playlist_item() creates it unnamed */
+		media_item_set_name(item, name);
 		return item;
+	}
 
 	strtype = type_to_string(type);
 	if (strtype == NULL)
-- 
2.43.0

