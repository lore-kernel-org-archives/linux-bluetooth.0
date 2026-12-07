Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652831;
	b=3IIlBNH/+gHIJqu0DgY4AeFtssLwlaRhpfKs9CXtR9sQPNivKITy3YstrpL1Y5cqeoIG
	 sfFIANHniPNu0IyCB8pKIlq5TcCp+1WdrPMkPSu4k+/BqNn8PYV6eMQjb1JtQaDa8vsD5
	 SU5aWwhyOkBI7arDb7gbeql5TiL8SNXs4418jrANvMqnwjBmOl9kT2rtx+tl3ODrcom3p
	 UXcTJWxrupcWAI3cvBXwzEscycK0b0vO/cqskmBrKrCpJPVA03QDUoJ2nKZrhREPSoCMb
	 4QRit/o5uYmccEOWVaRJztfUk9+KsTtIGmu9yfv+eAWOYbQgS/T63x7+qmao7HAEx/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
	b=N3ewMDf7TYxSWO0k0QiVKF2tiGvet8d2FJyJ1zn2b2HzipdZtLP5108T2U4c/8eH6q+3
	 N1Er0kUNqrC0L+bQfiZOItQ7z5LfdMaMVn6b5d/kI4MlxJKQwNokGhVKdysgOpKya3ni/
	 NFvB4dMCNw9rJLO21MFSJvcWFgnL1E2R2zB34/IRDvCogUzVtSQACkvstRtPnoPNbXuZl
	 SfTwPrsm/4FyHwIyzvwQnEfXAM+juvoGt4Sa3txznCylfvbTxZ4t1JJt2ve5l9X3Tyq1F
	 Cpan2lRzXjW2yULp+DonLDXMsM1FI1RTI6O2BWYMeg3O36qYUMsmZ1lK5kC37RVdjSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1mLb6c8;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B29606A32D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B29606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z1mLb6c8
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4af52002471so1750695e9.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652829; x=1797257629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=z1mLb6c8FIsSkK/vAQPHTjzynREO9bQWpR7jJhdnC2JSOYK57VaVcNok52uR2rHrYD
         5Vh5UdUiSo+Z8z98Rv+evT69AOJyqpww6IW+JXtkQdHaXdiYEHhYs4OswMmMQbd+BMxM
         aXcvM++rpLWWUsVLnB+Q7s5wF04vl7Uujx/OFTTNAPHbSkBFR5b4nSebTMw+muY+Nh0l
         XF+MFff2cuBgGKkAYhfTiWbYwf1RqpxyOlzgChMlgMqVJJtMjy1/MTDII3nYHthm02w+
         /SZToTL830qsWbJqk+1NbHl8PwiBuVdVYr3GB/MT8RSO26jGdsEZ7QPcK0s1vw8b/Zmy
         QAdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652829; x=1797257629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=edah3D7+xKm3Qxp/RpizxiYwKpHSE/0UsA9x6rIHni8KITa6cPii9cZpygT3EJjUYW
         qEhuMyG0LiwLq+CQAM6A9dJCQ1kzh/8Z6oxHoeh9bGq9dEfGwIi3FvfryJpsvtA1vxJV
         WpzEqPSPXwB5L+ubxrSy1nU/6AOYEmeYysUxF2GVl7+2c5vwQO+JnuffTm7LREXai2Rj
         LaM4fmoqYY2ldBqSTX2Md1nLW4yJJLykr7rYBPxPHlCSu7LChEnKZ8+5yhnpJ7A6W4/9
         qwfgbjNhfbp2WsajDLYsPLBz1iN1rhYQeeVGfQVYHh2NdWWE6JbBK2u7xR6dBD1rqlmj
         myLQ==
X-Gm-Message-State: APuU4Z8p44PHP5mqfYmTMFG6zvRABFjq4TzvBZyN3elf+gQSOnyqZSxu
	DNBYdGDyLQ8nv2gtrJj72dcyT5+rfcYT2INpSgJu6IV58tadAEKikRMOigY7N3dh
X-Gm-Gg: AZFdTZeJ2dq7Cd4rSijZVdWMG2EtysdVH1j4meTBaVlAO6MO0PE6g2dMQhabNjeWPRP
	YT9V8Qxj6pwJDkhyQB/OxTAqkG/9BImd1awD7m4OcKlPBDTwQjl5UZTNJICEk1cNra8wQBhuPku
	A2YSshT7Cbd2RPKJtGUbMgu4StN3kViPxUml2pxol57gdXTKeZag/P+LzbDEZyhm5nm+bvWMLrI
	gD4cof6Bleqb0iT8hlI4TMH33+p+B+JFnhs77mifYYEdd2sAdN/2+5pLVhdqvW4YTlkZvbeRMr6
	oPWljTOqClDEpqhn5eWbcMmLNWzP1qkxaqAlIwrZnui7s0+hNs/oIyi2yqvMSqH3WxoDJgmTrLr
	LzPSthixXC0ID7x8TeeY6TBI+CM+AaleukUYTHYUfMDzgc2HnpaLTQlQFFP/elW+auvgV1m0oAb
	SOZS71n1JFlhWnTtCb8XMVOL5BQET7iE/sUMPv97euI0dHiiOz9eoO+fEPDr+jNEkZiUndQ9vvo
	CN0s+f9K5mK1C/xOP7ikh0XS1nkiNfNlQcDRcWxvxj+kIb76YIDRs6DM9c8Ew0Rjq6o/vNrpmw0
	oTNxuhvyiD1n9yNOw+FPpRY4vNJJQ/kARrzQ8rgL9SPfmPzO6Q==
X-Received: by 2002:a05:600c:5707:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bbf101f084mr106186975e9.0.1796652829379;
        Mon, 07 Dec 2026 06:13:49 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm299174495e9.2.2026.12.07.06.13.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:49 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v4 04/12] client/mgmt: Fix length of byte arrays with empty entries
Date: Mon,  7 Dec 2026 15:13:23 +0100
Message-ID: <20261207141331.389383-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141331.389383-1-rolandschober1968@gmail.com>
References: <20261207141331.389383-1-rolandschober1968@gmail.com>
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

str2bytearray() counts the empty entries which two separators in a row
or one at the end of the argument leave, although it stores nothing for
them. The length it returns is then larger than the number of octets
given, and with enough empty entries larger than the buffer: hci-cmd
sends octets it was not given, and octets beyond its packet.

Count the octets which are stored.

Fixes: 95e89cd2e4f8 ("client/mgmt: Add hci-cmd command")
Assisted-by: Claude:claude-fable-5-2
---
 client/mgmt.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/client/mgmt.c b/client/mgmt.c
index a7069e5bb..bdf1bbfec 100644
--- a/client/mgmt.c
+++ b/client/mgmt.c
@@ -2398,9 +2398,9 @@ static void cmd_set_flags(int argc, char **argv)
 static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 {
 	char *entry;
-	long i;
+	long i = 0;
 
-	for (i = 0; (entry = strsep(&arg, " \t")) != NULL; i++) {
+	while ((entry = strsep(&arg, " \t")) != NULL) {
 		long v;
 		char *endptr = NULL;
 
@@ -2418,7 +2418,7 @@ static uint8_t *str2bytearray(char *arg, uint8_t *val, long *val_len)
 			return NULL;
 		}
 
-		val[i] = v;
+		val[i++] = v;
 	}
 
 	*val_len = i;
-- 
2.47.3

