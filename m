Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632472;
	b=zPx5W9M9pV5LF1GUtD2RGL4yRroSrbdn8RNjHX0bO3NwjpY9HW2aVbkwaouHVD4Lk+Jf
	 iNYz1uIt4CdetFnrT1+v5L1wzYjpVP1VuwK4YAaOcUEpM9M2UtV2NlXifTxL6qqHB1WKB
	 TW8AZ+qgTJ3rTEExPC6Yx1sadElf3VAmyfY7XO3knItzcI8gC3SHgN3zve5+4VvPN0GDk
	 2RSSjnGa7pNaGLwHgK8pB2aiCW8aV7gJcIe1a6LoCGOrz1ugF0WlOvBSU+uIYd/Uonfol
	 J314zxcBR9GqxNv6NywiFIFh6YanNF5LrHgFMzW37+CbczsYLDaMqcinfhxtZV9ltiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vT+2y8tpp9MsVr2wetMRqhRdymO5+4EYhqJgnP2KVe8=;
	b=zyZHmLquMnbcSOr3r1nPAgPPXO00vyG1PqNYLLMFOcv0bvN1Enx4QIVQlkzWng/c+DFj
	 vGKRoLA770119uykwAaTVyhsLLtT7ANqhzjQMJT22n5DY2Qm4ljJJPud0CnAMbk5hhrqK
	 t1yS0dSnUzIs8RloJsYrXD9FchDhYsamUtbefTzRAFjGL2oFjc8BrEjUzDe7EKoboyw+X
	 1T3fi4OPnHaOOJKxKOTwhZwOhtt5ofJp1OGRS319tunsPOML4q6i6H7mtDQ+Mla8Hp/uu
	 Z8tRuUHamYafuT0wOZ+/hidsRGt8hwUeGSmCPlbN01LOJu73+Fl9j/mXzsleH9PEUFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTMZVIxc;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD8D606A687
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD8D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTMZVIxc
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf39370c4cso2235745e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 04:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632471; x=1799237271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vT+2y8tpp9MsVr2wetMRqhRdymO5+4EYhqJgnP2KVe8=;
        b=FTMZVIxcLSRInmgArHUZ1sLipKsr8uPf8oWmJleUjyq20K5ScKdLncQmJty65AwMRd
         ZOWMUmdmRBMey4kD3zQyCEC9209CitVrUzBXFaxmLJq7GJGQFTsvvsvNnCDbL4FzuxHy
         Y5NLBos1DHRJ1XnBiW6gH1mqeX/SrkvmmuCD8uae+QB1TErI/RjV9w+Izohnd+heqYHG
         LZ6mq+aN9FFusKBwFvsezBlePODeBaqWdqAefU7RpFco7mTT8LPuNxvn3tNIMCqmCAwL
         1qbTGFrFB71EovT0XpPr/GnW/qtq/slq5sxBo0DRix4juTd0ETxFt4egih8cz78ppa/Z
         j/3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632471; x=1799237271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vT+2y8tpp9MsVr2wetMRqhRdymO5+4EYhqJgnP2KVe8=;
        b=0mFjvprjXnfuye9KTw3gAzKOnOHlG4mM/SdKsFV+rl2LbbdGqCC5hMfNnPVaWIIAC0
         HkSHaKCs6e8T8m5p3ITLNnTOUTS4Ww620rZP0xb7D4hnXkYH7zxL51jlGP7Z3SKtMtPj
         4kWF41CKbn40aP96aJgFjAk8uaZyPSXwq/qCKSAbzG/RUP87NBzgV2O7TSnElQ3eeHW7
         6QW8qEj5s4y5/D51LmuIJTqeBuSM7J8VDprxstT7lvxk0zXXLhWTyKExTdiibc+jaQoF
         wFh9CQyqwmXVJW5T51ex6ksp+50y31rNcEdCzj+Imvj2WZ+G+wzuW4DnPQHD4P948Vxu
         1XHw==
X-Gm-Message-State: AB4q+uFziVTI/VgP8prjcdp72yJyvaNij0fUXnb0Q9NfneoLp5ScLCaT
	dcLZCNivbV3T9fD+otmhP/HQJIVHo/qn0+8xBCIyqJFRhKBjCRKhBBhIQwHsNA==
X-Gm-Gg: AZFdTZfwQRxocr1hAx8wSqf+6W7onC5Z2o5GN9SI1ybI39m7xYzLHtriB7SSs18nOF+
	QBxQANf3Cbzqo+3GXSCzlQxSTbQzkXP67do4lAZtWwQJqZXy3wyDxGZ7MsJosOigi9cPyvcE1/i
	x6+8m+PGJbQ702cBePATCB3/SPgG7WCmXWczdP0uugDTsCHpt3xX0rxYXZbmrR1hBO/6dBTnoRH
	c8RuxwWTjPl6rQVEvM19YAAneiqeEIU7kS/RKZ8avkU4DaDvA9hUUz2EaIOdHmv4P0G6w6LZ3ri
	r8UZzLvEzST56C793fU2yeGg5RTGpswzPC4TUZNysAtTb7wSy6EpWp1XKhWUBmZ134HFMdaXC0C
	MkPKB3UdOeTsQIepcFR4/tHEjBVSgW7+ywN0KVz/AbaablsRA/hnGMaC/XT6AR4LLjuiZL0Tqlu
	WVceck003+GHjjJPtMWAzecsGxA0rd0h5Vp6tNmtQ/3ewPrPPafp1pOxTr+sWd+/rfXsTF5vWuu
	KHFsF5l1VGafxoQBauURSyomcyUg7j3PeKWSNyjPZ5/xaf5zZP+1OSI14rtvPdcJyF1GXLRGc1i
	KP07yzASelU5LSF5EnBtJun6PHILgNys33gGfp1VWgCtPcV+zSTe9l9AHK3Mzt2h2bO+5HqHNlc
	=
X-Received: by 2002:a05:6000:290d:b0:4f1:3c9d:5b9 with SMTP id ffacd0b85a97d-4f13c9d084amr36390595f8f.3.1798632470571;
        Wed, 30 Dec 2026 04:07:50 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:7f00:2919:6681:3446:5e6e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm50194183f8f.41.2026.12.30.04.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:07:50 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ 02/10] emulator/btdev: Check the length of PA commands
Date: Wed, 30 Dec 2026 13:07:29 +0100
Message-ID: <20261230120737.1566024-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230120737.1566024-1-rolandschober1968@gmail.com>
References: <20261230120737.1566024-1-rolandschober1968@gmail.com>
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

btdev hands a command of any length to its handler. The handlers of
LE Set Periodic Advertising Parameters, Data and Enable and of LE
Remove Advertising Set read their parameters without a look at the
length: a command which is too short makes them read beyond the
packet, and LE Set Periodic Advertising Data copies as many octets as
its length field says, whatever the command holds.

Answer a command of the wrong length with Invalid HCI Command
Parameters. The following patches add to these handlers.

Assisted-by: Claude:claude-fable-5-2
---
 emulator/btdev.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index b9f126c58..a19df7d1c 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -6010,6 +6010,9 @@ static int cmd_remove_adv_set(struct btdev *dev, const void *data,
 	struct le_ext_adv *ext_adv;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	ext_adv = queue_find(dev->le_ext_adv, match_ext_adv_handle,
 						UINT_TO_PTR(cmd->handle));
 	if (!ext_adv) {
@@ -6067,6 +6070,9 @@ static int cmd_set_pa_params(struct btdev *dev, const void *data,
 	const struct bt_hci_cmd_le_set_pa_params *cmd = data;
 	uint8_t status;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	if (dev->le_pa_enable) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
@@ -6086,7 +6092,12 @@ static int cmd_set_pa_data(struct btdev *dev, const void *data,
 {
 	const struct bt_hci_cmd_le_set_pa_data *cmd = data;
 	uint8_t status = BT_HCI_ERR_SUCCESS;
-	uint8_t data_len = cmd->data_len;
+	uint8_t data_len;
+
+	if (len < sizeof(*cmd) || cmd->data_len != len - sizeof(*cmd))
+		return -EINVAL;
+
+	data_len = cmd->data_len;
 
 	if (data_len > MAX_PA_DATA_LEN)
 		data_len = MAX_PA_DATA_LEN;
@@ -6300,6 +6311,9 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 	uint8_t status;
 	int i;
 
+	if (len != sizeof(*cmd))
+		return -EINVAL;
+
 	if (dev->le_pa_enable == cmd->enable) {
 		status = BT_HCI_ERR_COMMAND_DISALLOWED;
 	} else {
-- 
2.47.3

