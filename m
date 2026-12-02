Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224671;
	b=s5BdHq+4yZKd9bBqHrXFajiyr09rQ4DYrwGYOhznGN04vv3OVFRDsOpB0uzOAIm5iDbK
	 h+yO+633w7axMiOiub17Am0rgY9+HCopm4XVeWneC3kaioz9O24fLBC9GM6FmNDpQjSzK
	 ek0JM83QgNtUyCjJ5o0DTkK4Av/M4atranaRvDnEPjBvp+NOFH9wNVo3O8er/OQCk+CSU
	 q2U9zs1CKjABW/AbxHDXJi5/s0zLdQSfjcUGLN+vL3FeYbAtBSWGfaxj5Ze+gNLEVe/Rr
	 K/9WIaa68YGNd0b/k6F9AD4GlDoGBvdMiCryycK4C4wngQdUpuYbFFFTiUv1j+vbVGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1F9X2TYCoQk5hwTppouPu0c3yDrI28xJbqwTOQokKo8=;
	b=B74I3ahGM8qbBXpZWbIbPeoN0zH3Q6WMt016fZqeIkDIFd2GKBdPp1B1JtITjF/qHtI4
	 9UM0Q2X5khE9w2vFgzxDTUGRAsFzRQ00qX56adA5pzudaBdq/30sgySH447VVjYweeXPm
	 UGUz0XuIWIuerjVZXL+6CuKjkSm9mlcKBmuegfzO1fMoUDnGzdetmagtRaMZByw530pTe
	 elbnEWWgoc3e+g0PIrJ6hoWXy1qJ08lehoVpUwBRN39vmBsk5AblYZ3Np7jOgJHKP++Sf
	 DjwE38+88OL0SPwqdjj0bYZmIWPlrwppsZX/aL6COwx55PDX+06sb2rKHt1eh2mqntA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk6PfEKd;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27AF606A33F
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 15:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A27AF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk6PfEKd
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso70047095e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 07:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224669; x=1796829469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1F9X2TYCoQk5hwTppouPu0c3yDrI28xJbqwTOQokKo8=;
        b=dk6PfEKdEvJjyLRlUnBWnINmoic7zv1Gm7Uqx/yKdP8uEMgYokWYEgBGY39meGJNLy
         ioNh4Wy+PAcQ2wBjjDXotPlCRAudrq5ZmvT2EZ5rWk5Mhz/G17jUP2em6y5gr9ehy0wm
         jFxn4T/59Er0KRgjbc9Io9hViYZKvkJpIjuh28FMSHNKsOrepCX2kn7hiCP/3TwL7UCE
         AZs4UFleiQ28txbYsgMPP31HYX/tC2CRLog5WFFBRzTrd9czT3ZmU1NWewGgBAux9twB
         6wFiMrNQ9NnKBrqchJHxas1URluGPAKrs1b/zSF0M6lug3dSAZ8kXOxqmTKLxQANcCcq
         5Jew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224669; x=1796829469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1F9X2TYCoQk5hwTppouPu0c3yDrI28xJbqwTOQokKo8=;
        b=0SbTY5qoSBgNELL7XAECoZjCMps8BuyqlPmX3g5FqIs8AY3LBsvIHopJhALDJsl1OF
         x5lD5ehIF137iTOVCtmLUNLdaIxJMhJiVPmjMBK3IA5tx4eerN5Iy+HoEthDwwxAyTZn
         orctnOUIhhxVPd4rtiQQITyqKO9w7qo/dTmt9QAxf+D33btMHV1/t58XXkBNfIP8HYNl
         VuDZUYPXImhjb+AOob/kOJH8EV2ZrFe4oJ2G+7NGfqaZqeFDUYJ7pB2S4PvBsIFJtOvE
         HXq2DPgyy8UdJpw5DIS0Sheu/FgLl13j3u7VL8RPBLiBlwZkvq+TPjkWViiPc8edR/ZH
         7McA==
X-Gm-Message-State: APuU4Z8ZVMcSIwqyODUg7iSCs6sLtJgFEsyyiVhmM2d43U7Rs+HyEXE3
	D55Rr2AH/3Wu+GwImfB0FUImWFfWjIAcMMHzREM2jQ73iXW6I6DOCpWyEtpI3SIzfZ5MOw==
X-Gm-Gg: AZFdTZf4doy/5M5XuXC/QvlbEm7CL+Ku/9gn5khnU2e7WCocZYjbrp2t+82LeXfrSzy
	UO/dD7CZLaKKlYsGtMmxxzXQ4bObPUGbd9ArwkBTorDSBqWwUceyNjEeae7Dxnad04/W1VNTcSJ
	Mir8yHHG0jEeopKMaqkVq/xbWC072/IAAHOcJ60DhDh+K4lnaqdZdtkhubuFMWfB9LYWeNAT4yw
	i00bLU+G2WHFYvu17/9ikbvKXi2kqNxt84JKU0cn1XD8+39mOja4BlHaNMNzZU1VkZndusMbTxP
	AtDXGffH1lQlfm/BYN0DeKgrzl75UP1nth6Ru4VMnhCjgEjGVPpwEYhGzuUyNGyp43GPFQk6b/s
	djK94ZNY/OD1FyxsRTVHNu3TZ94z6WB2RaJ/lRoPndt2Jahe8nQ/ykcsep4Dg/LHDXq8hNCugfU
	19CVPG8H8NctmqT3RFXIaJ1M6Mq01P+g7VZgrSuyCFa2LrDfY/aO3KKhmVoos4O1pigYtUrPyNo
	1JpWH1xnsktnfB7ISUVc7/zQkTksKmPwYVaT3vMuz8EePjzZkbCqhaYVDjqBspTibQfZ5b9FsDT
	qDgjDkwWTWHUOEoxN5z1Q3SnN4DLjJahCsN1aVeWGgvHdA0yUl5dw474H1W5fYozdfskdhylruF
	fjqFb6LhKG1OkhyARNZQMrTP5OdjLiy55dDBVLzcsq/jR/mm5hXj/POI=
X-Received: by 2002:a05:600c:a43:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bbd924ff78mr37819895e9.33.1796224669150;
        Wed, 02 Dec 2026 07:17:49 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm27914093f8f.53.2026.12.02.07.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:48 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Subject: [PATCH BlueZ v3 2/2] advertising: Fix duration and interval endianness
Date: Wed,  2 Dec 2026 16:17:38 +0100
Message-Id: <20261202151738.1146722-3-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202151738.1146722-1-nithibert@gmail.com>
References: <20261202151738.1146722-1-nithibert@gmail.com>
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

refresh_legacy_adv() and refresh_extended_adv() write the native-endian
duration and min/max intervals directly into the __le16/__le32 fields
of the MGMT_OP_ADD_ADVERTISING and MGMT_OP_ADD_EXT_ADV_PARAMS
commands, without cpu_to_le16()/cpu_to_le32(). This is a no-op on
little-endian hosts, but corrupts the values on big-endian hosts.

It is inert with the default values (0 stays 0), but A/B tested live on
MIPS big-endian (OpenWrt/ath79) with bluetoothctl's advertise submenu
and an explicit "interval 100 100": without the fix, the device stops
being discoverable by a BLE scanner as soon as a non-default interval
is requested; with the fix, it is discoverable again.
---
 src/advertising.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/src/advertising.c b/src/advertising.c
index d07068c..ecb730c 100644
--- a/src/advertising.c
+++ b/src/advertising.c
@@ -1060,7 +1060,7 @@ static int refresh_legacy_adv(struct btd_adv_client *client,
 
 	cp->flags = htobl(flags);
 	cp->instance = client->instance;
-	cp->duration = client->duration;
+	cp->duration = cpu_to_le16(client->duration);
 	cp->adv_data_len = adv_data_len;
 	cp->scan_rsp_len = scan_rsp_len;
 	memcpy(cp->data, adv_data, adv_data_len);
@@ -1111,13 +1111,13 @@ static int refresh_extended_adv(struct btd_adv_client *client,
 	 */
 
 	if (client->duration) {
-		cp.duration = client->duration;
+		cp.duration = cpu_to_le16(client->duration);
 		flags |= MGMT_ADV_PARAM_DURATION;
 	}
 
 	if (client->min_interval && client->max_interval) {
-		cp.min_interval = client->min_interval;
-		cp.max_interval = client->max_interval;
+		cp.min_interval = cpu_to_le32(client->min_interval);
+		cp.max_interval = cpu_to_le32(client->max_interval);
 		flags |= MGMT_ADV_PARAM_INTERVALS;
 	}
 
-- 
2.34.1

