Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816536;
	b=qxOiBmVSWiT0NBCsE7we9iW7D4JTBjPwesg08icBvrKMfONoTQLGaxotW7Q6suDqlTqB
	 JsuW65R129b1E/S+eHCk0OxDXo7kYny6SUOgIH2FteY1rIhC9gauLNgpC2+wCxuP9Q+eN
	 FeQ3GHDTpSKHkDYwXOTqcaPYx6azX4Body920JZ4eqsx3MnHIMBWp36q97JUx23aMw9Zn
	 pcgBBf/FYnKCrn04p8xq6A7UCD3MTDnt/NPzPBTUoP2+kPcLvPw8C/YHL+pxuOLFbm1AF
	 PwAjojoTHD1TzDOYbteyAlr3HgaJdEVWHA66MLmV24KcS1LgYClpGn68hwwgMVC3crg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
	b=NeK+qxPYveOFQJR6C9NAs/y2FqZY9DvNoyZQfxtfKXh7P0CjB0BTXtlD/dzZwP9GZWkb
	 AwBhxYQE3BzqkV3Nl07sjdVYLGtzlLt9aOiMtHixYUpxg2Kps/M3bVdkFEWPWwOoxSWm/
	 J16f6Ez8A1DBgcYbmiuyWrlmailn9I5S5JCWtrROStySuw0QFb/sbFm3KaLMlKT0vup6k
	 iPEeKXMNARqSKlb2K8jYGAitKaxXtJmgDdMaBpmdlDimfamONUDPMmFijlVqeg5r7BA6E
	 jmCO0d7sgHq3azK4IyKlVTK2nbOaMPA1GD1fbnxjJXayaG7Kn1AQJNgKFsd7b5JxegA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEhG56EV;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1579606A334
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1579606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEhG56EV
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so1096535e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816534; x=1797421334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=DEhG56EVJXDf4ZBiTAsiCIKxPwYHqPISYo20YQkP7qhmlb6cLej+SikYnd2SBEZ40M
         xABiUnQid6W0AgONWIkInSKYJsk0JGZ49Utq8Fbs0oFK75XHLDpqhFmZB9D+2e807Xiu
         dNHvYOHDoY/e9a6onxFaRnLRs8OMOl+OgOlQ6PqgalLR/K9clr9I4hePLRvDFrX1WiMX
         KBI6CbkQBchTZ3o7948LokkzK5Yuszdwpib9ODemmi7y8jn9chh3Jf/MddLs6y3eLJUd
         ydL6/NoodMUtccECZCSQXo9D7hOfTc5wuaxtwZRlOrLq5sEhBnehtuSXGTvNba1+hzAT
         IRAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816534; x=1797421334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B3svMkPwBT2clAc6Oi+xSb6OstDUP7tpkpmjbF+rSa8=;
        b=RJj1AZ2Tn2uL3vlq9TSX8+10BRNSOskZab8S87FVO4FPdw1QJf1vL2ZiZPNKkPVt88
         0IV3e/7yY8se+l7+whgWM2yXhnPQm28tf1AYhdPFdYH1jukwPxsWdVl79Z/chp9Ruczg
         LW6N/Ev2Je3vzTHLJPfa/F/yacyjkS4NyNRhnKODXJHM8zC+zCPo8CDBNIlXGh7PDdqJ
         In0pzb3i3LW3Wj9PRw0MkSVZalkJTifOKU6PPdN8YL/GWUhB1dVEKOihrbESjz1JSMS6
         Lmbyv3TZd22ICnHlgN/NuvxblFITEatJC/El+oPUoKvjafX+trtaIlBUWUq5cSLH33OS
         a3kg==
X-Gm-Message-State: APuU4Z/OcjeUVka2LQX4ihg5BtNct8sv/soVD6+g8W2c1S52oozzdotb
	GnIYCsmuVLcdw6ap/odPClDyFrzg6v+TX0YR8rjWKzrpF18TKqEx/O+eA3p1nvBp
X-Gm-Gg: AZFdTZciaQpjXZ8gP93bA2TqKPvSn5WSnYB4d0/qpdkSD7oZ/CyePFagQgGhPOSzRL1
	HogOaGZ6/qxt/FXKMbL+w3EdcOvXuGQ1243nOc4iSrtfoP90o3S/2M76RyalccMRCBdz0kX/5fn
	VeH5UJAvNQdOAjvjxOZns++mBTvrb6+zgSaTy0/h5uenSAK7mz9vAprp8d8kicVgEG6+x9NBXP7
	+UYg+hWoPF572L9MHINMQbfWq+LWpiMrxfnTAaXWJ8DKoiaFbPLNSgZoWqbqrZIO6S4J8RGbLHi
	4m7HKneF7Vo6GfbGBk1kqkXFYyLaDoXpDKRSaH59Q20EfdZtRCxKPhqJ5+RRxWt7mbvlJC6UG64
	B3xu4Rb2JrWd/yozPXVzlrxY1yiy4M5Okb5DAK2E1as/I9uEDjrl+ujmFJvcTWfFE2z/eLaeq1b
	9EMUSRHX2atoQsoTV8f0r4PRqxFpo7OxfTJqsGq+h8O2+JlOz3JGmDA3GYzyzCwhU7HHQK1vl+R
	bAggIkRxl6v+RmZ8tdHq2sfz4dR7xijY6X8Ym4H9p30VALYn1s9+vj1NC873dIZvh6r7PwiB2zs
	rt2MWHC6tBf5uY0Xx5Kza6enDmMSnjULhmRwBxbDp5h7TJ3jWnmNYQ==
X-Received: by 2002:a05:600c:6c87:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bc11f003dfmr13732465e9.2.1796816533995;
        Wed, 09 Dec 2026 03:42:13 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm44566875e9.5.2026.12.09.03.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:13 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v7 05/14] client/mgmt: Refuse negative values in byte arrays
Date: Wed,  9 Dec 2026 12:41:48 +0100
Message-ID: <20261209114157.419428-6-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209114157.419428-1-rolandschober1968@gmail.com>
References: <20261209114157.419428-1-rolandschober1968@gmail.com>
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

str2bytearray() checks the upper limit of an octet only, so a negative
value is stored as its low eight bits: hci-cmd sends 0xff for -1 and
0x00 for -256, without an error.

Refuse values below 0 like those above 255.

Fixes: 95e89cd2e4f8 ("client/mgmt: Add hci-cmd command")
Assisted-by: Claude:claude-fable-5-2
---
 client/mgmt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/client/mgmt.c b/client/mgmt.c
index bdf1bbfec..fa5abec9e 100644
--- a/client/mgmt.c
+++ b/client/mgmt.c
@@ -2413,7 +2413,8 @@ static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 		}
 
 		v = strtol(entry, &endptr, 0);
-		if (!endptr || *endptr != '\0' || v > UINT8_MAX) {
+		if (!endptr || *endptr != '\0' || v < 0 ||
+							v > UINT8_MAX) {
 			bt_shell_printf("Invalid value at index %ld\n", i);
 			return NULL;
 		}
-- 
2.47.3

