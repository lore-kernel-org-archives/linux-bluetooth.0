Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713537;
	b=3JfONaKU1BjiLnOJy7TiUeHS89wbrEXWIC1Sl1VVWgbiucOP+gD2nqvqZRPI+qt7wWKt
	 gGfQ3U8eHfkGROlZC26io7Y3nKufEDTgTka8IjPq2FXNV0iuI86LBjk2qu9DNHkCeGFV+
	 4ZaJKyp8EfbJgnsN+sAFVNU0aILFRAQwkn+zxL+5Ur16969qT17ZssshRYPV1Mcu5XFVe
	 mpwvziEIl5W9EcJkv5857faGHByD9ZyKGnnMwFGh6f6+muYAaL+4iud2Pwfc4J7TWwpGL
	 vzvd5TxZLGBdk86KU65OxUYR6vuipqlsnjJJyd4jUQsLsi9XRMxvIcTTbau3LxgJlzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vrfouElNS4b6Cq5nNOXJjYRhUiEZnVZ8Guvy3vI3EeA=;
	b=5f+20tnXn/NXrsP4cucVF6LoyKOZzl+R7b6KiKxTllu0Lh7jZOf5s07uYu8rwtjk+2L9
	 7UtpEFbFSY/i4htca16hcp66HIsOM5FN14WkF7tg23xgcp1CnoZPCj/h0jvgZwZY1xbEx
	 us/rD5E0AhqJRWFNWLKRQifoO3CeC7R0R1SWq8lOUI5xMXb+AHUjjQbR0yK2d8NHSOgsN
	 gOPENrzvdHAP9+tcmdELPTvXS8snxcK1q2R0i1d2Pj8yadJgUzj8lig4k0NZJ9GfQ8VkC
	 l+dFooA9YB/wNCBNNeXags6pvku7tl+Kjt7GdRn/wrCLz7MaWovAWKM8AjpUChFigtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz+AadNP;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239FB606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz+AadNP
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef47a892afso884596f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 02:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713535; x=1799318335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrfouElNS4b6Cq5nNOXJjYRhUiEZnVZ8Guvy3vI3EeA=;
        b=fz+AadNPwDca2Z3HQJjFD1IKbHGzWyGsX11K2dCHRDEc1FiSDQ/NjIpyTauI46uOZQ
         9w+62KmNUqzLuRSBmw4V5Y9oCu/Jm7lJk/Eim9t0lbnd2IG3/KzbvaBSCTE1lxwF/cWQ
         NpMoDOPiF1Qa3SmZ57Xu647ktmfPGsgD3ZGyyEPaAhvxHhH4Tx3Y9l8cLO77aFZBar0s
         IY4NMzp9lvz7NZXQEq2OijcWqvS/ekurIQb+B+rGw/Qz6mbqaIYUHpZL58TU58q9blok
         gvFhbNXlRwTyTbmQEJhJbwujEVmgubrJbIl1+MRNl3fONc2iHtNtYwh8a1ueUN+nMQMb
         h6iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713535; x=1799318335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrfouElNS4b6Cq5nNOXJjYRhUiEZnVZ8Guvy3vI3EeA=;
        b=MqNdS2+dKj3GUJyE0ruLxxMBtiU9QG/twQbwSE3CUqA4zstb5OlzfVzQifx+NfVEik
         SAPAtQvBcBNsPYafajyCmlzQCVXmmxT30V9gYGYMbCG+O/X1hS/XKs4wtztMbDnWymkK
         ExrxW3UkgLhZrc4MZ5JQsY8mB3c8dB4NOmvYeGv8lqVMN1xSkGzcmk0mZaceZVaj1Shh
         9bEfVO9h/wKmA7KV2miTL1ulqbU1o2C7REnViAZKLyiiT0+YSYIZkxdVK/mEGAtL1+4X
         l6UAo0IMJFD6YAKp8P5qtNTrJY4r4N5YecI9naVlitHIb1pT/oXpyWYHZyVryXXVe5Bu
         0E9A==
X-Gm-Message-State: AB4q+uELztRwqkUzXSEIZIn8b8bcYVbLK4fQ5t/lcJkomQyIU7OFEYT2
	c7XbrDRfHp23T7tgO2aMkEp2SasbpYdfm9DnMPWZpMzG4NNMmo1zHTQMpiN/wu4H
X-Gm-Gg: AZFdTZdBuWHfV1qxNt6s3Y4MVvSwqd5Maj0LVCjzlQg9naCgQVvteRdmO/S6/GCk6Pr
	ObHicXLkngm2CK9mTYkKI86uKBkS+2soz12gU/8GS9BZqcFerGqNSrl+Nd1h6JoDowNuuVhU20K
	f/mOKROGAEyqMUGvHEMPVIAXfmQ0ULTXS/QK71w+q4NgYOFMik8fm+sehQ0uCdl7IUD6PbfvG/m
	kgJoT4JVs7MF0O1jW1wC7n/K0jjQNtJuGzyjn5qN4RmuVxnIyyu9a5ZMUOIOntks79eqNy9nyBl
	6NQWLpy/VIhhfKWPHG6/rsOAtPlyw+o8CF8DvM9UlyZ4iMZLXwvchMbSr7rZ601MCqJNd9roPUa
	WSzGJ1uS9dAtVTnxqVcc+sE9V/p6UFi9PZcZvKRrJmFV1ri/TbEwQ9HpvSasA1Yibmuy5sLycVu
	9xhVYQsEJb0yZGh1B46ykCeOeNYW2nBZCWw3iYaBKGS5XcXR8qwiBn1j8XT1dtBoYC4ud2PB1WN
	WYOi5wTWy7ohD27a7iJ4pebuUAX7+3TZ750yOcASn2jNM05cGX+cHtMY5tgUnPWzNa1b5pA3K7L
	huZ0l17G488Qmkxp/wDqdpldPcSJQ0jc3pPNavdk/h9uKAWpPh4wJyyherpwc+ynjaLcwe3PQtq
	7
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr432435595e9.1.1798713535359;
        Thu, 31 Dec 2026 02:38:55 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm401134555e9.1.2026.12.31.02.38.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:38:55 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v2 07/10] emulator/btdev: Allow disabling what is disabled
Date: Thu, 31 Dec 2026 11:38:36 +0100
Message-ID: <20261231103839.1924720-8-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231103839.1924720-1-rolandschober1968@gmail.com>
References: <20261231103839.1924720-1-rolandschober1968@gmail.com>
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

LE Set Extended Advertising Enable and LE Set Periodic Advertising
Enable refused to disable an advertising set or a train which is not
enabled with Command Disallowed. Disabling what is already disabled has
no effect (Core, Vol 4, Part E, 7.8.56 and 7.8.63): succeed for it.

The kernel sends such a disable when the answer to an enable was lost,
as the controller may have run it.

Assisted-by: Claude:claude-fable-5-2
Assisted-by: Claude:claude-opus-5-6
---
 emulator/btdev.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index aba7fa443..876b72da5 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -5931,6 +5931,12 @@ static int cmd_set_ext_adv_enable(struct btdev *dev, const void *data,
 			goto exit_complete;
 		}
 
+		/* Disabling a set which is already disabled has no effect
+		 * (Core, Vol 4, Part E, 7.8.56)
+		 */
+		if (!cmd->enable && !ext_adv->enable)
+			continue;
+
 		if (ext_adv->enable == cmd->enable) {
 			status = BT_HCI_ERR_COMMAND_DISALLOWED;
 			goto exit_complete;
@@ -6616,6 +6622,15 @@ static int cmd_set_pa_enable(struct btdev *dev, const void *data, uint8_t len)
 	if (!queue_find(dev->le_ext_adv, match_ext_adv_handle,
 					UINT_TO_PTR(cmd->handle))) {
 		status = BT_HCI_ERR_UNKNOWN_ADVERTISING_ID;
+	} else if (!cmd->enable && (!dev->le_pa_enable ||
+					cmd->handle != dev->le_pa_handle)) {
+		/* Disabling a train which is already disabled has no effect
+		 * (Core, Vol 4, Part E, 7.8.63)
+		 */
+		status = BT_HCI_ERR_SUCCESS;
+		cmd_complete(dev, BT_HCI_CMD_LE_SET_PA_ENABLE, &status,
+							sizeof(status));
+		return 0;
 	} else if (cmd->handle != dev->le_pa_handle ||
 					dev->le_pa_enable == cmd->enable) {
 		/* There is one train, on the set which has the parameters */
-- 
2.47.3

