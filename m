Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735678;
	b=g/+27DD6vnxr8PY8dX5LIasoqIkngLifP5ZP5yRebA5tSOoqRT5FTyU039wUIoxK90sK
	 fA4zAs2lrjl7YC+clxhR/5vEw3kuj292nD+awUWS6FLx03TgWTjMtQxnP99KesQP6yJfl
	 dtsbOlsAk3ZzKUUDVcnJjTi3AwwCKYxnkvBhlQ9SbcgsvOzPX16e3Yu1JZWhTcmOzv3O7
	 FBtwalTtOrW/yWhK55UdvYEuaJ6C/Ok8rfEIHHHe7m5YgR2gO9MuVxs7BY50Nz8oGvvpd
	 LGFC4uSqLBcwFmSN7bkgoKS4fMh6woqvVXrvY7IIoBn6+BOnG8zm3YRZRAk3Hy8EZ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
	b=Qmglg745xtF4AvP8siOM/ikt0oOiIU5zCXdDNpODo5fbpP0KAqajDRSzvLYnv/6Qaa2U
	 /pkS9NALxoRofL9jAUC2YfPRfgvmtkag97NepGepeh0l/YywqhIzOXp1o/TJhuwAbOoW0
	 oLP6TQQWMcsPbpKKPAt71cKTnkx3bCGEIn8Qc3vsBaf2gK2p5TY7cc9fM53c7AFXFv8a8
	 t8VoUQFMiw+yiywwb6m4v39kWpoEVM/pvk/4LGAT229/qc8BwBMiouueP6Ce00IXfrKld
	 RK6xd/40Ub3AuXMcfvVS5Zdkr6B/dXuJZ/Lz6vvcDyMZ0y6x37v3af/DSEuCArvNRbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LW6E78RR;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B746606A334
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B746606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LW6E78RR
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso3244485e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735677; x=1797340477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=LW6E78RR/MJTMuQUCyk023ytsc2VWEP8nXEfKe5hXhYF0zo4faLFJunVQi0QxHrd1Q
         qZqpQ6sJr+FxXqBmVkoOCKpzMiQTscsgsl0fC6pcU8/vOeOyt0IpGBhkvp2H/c3x/+Xf
         yF2qaAR5XrCuVx5XeQfY7lbUyoT8vXXILle8GN7auwfR64Sa1bCQdKSUeTQrbWBCNR6B
         yTPMDf8eQ0enkSg3CPbocfhMTUmk4/Fkrfz/64YVAMjyFmDKe1tb0cYkCw1GaF/ktCYw
         M5iyGx3CCivooRbD0dHtdCH7P+4f5+hohNUNuPINBqHaYxTb7O/bZRaUN03GVF4DD1C4
         9EGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735677; x=1797340477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OVqslRSoHP9+yRDx4zgqV59T9RZjH+Dmt4Af5PhnTJY=;
        b=tuV+TcTayFo8ngaaAZjGSZ2SfWWzwcFJpFAQUmnvQsQqWMFGVZbuLyKQ4vcsv5sr7P
         ZMonCAjVJt5j198SCwzO5JwLWs1efJSnQCr3d/2l+gvXpCmw+Zru129ApomUh1o//S9o
         my3TxE161TTlHAHpLE7tjl2ImutOHfZh4ezZB49TDcXhlw2VhMbUjidu+3h+u3v4UR8i
         qgfXFa8UFt55Vh1p7mU85sGseZQ4DBKcxi32gVlOIZQ5ULsXTTIG8GWTc+p4J3QFaC2P
         LPsbdmXyEFIsiq11VJLl1a5KzO9BKdy9KzNtvQE3L8Uv0rdswWgXETVRmGGzd3KEu/1G
         EFjg==
X-Gm-Message-State: APuU4Z+Hn+ZkSqdIiVYS08oWTddtecQ3fXCbgh6tMMfLEjhGR28/UGY9
	+o3dtx2VmbG7oE0LZVi5iYpaDtnIHonfhZ30fiEudIb1FHvIAK9GOHvHFXdgchL7
X-Gm-Gg: AZFdTZeBnFFIFl6VJYqnAF5eje4gsfrBg/MtJFwg7A0k0XxKlbOOE0sdN8lMhxbpCjU
	3I0ZfLlrzJF00/SFUpF6I48GQCJm9C8C/VDE3JdlqerRIoMzNDjXRQhNLDicAaNkutUx7UYHgq5
	n9GcyHwQMA+Soc4EPlKvVKcgHV7k/AUEFnXl4LpJC0Z6rJ+aztZM+dVgFN5qqwaGUJJWyL3Rvw4
	eeSx+ET9lXAR3q9wMS9uKnY7LPwptq7THEovGs6rUKnzs1OVm0Gbvi3/hMv9ZP97pyHZRh5DhXz
	ly1FIOXXtOHlszv8mfthkG1KXNAFbUk4+akUK1rOkNZnMajYhNGYcyAdcg6tqFYODVQWRWcBP4q
	3aHzttICD1VAN4t0qTTizFwJKkIJYlIVtFud5BOPiTS3fAYe6mAQJj+cdwhETteOhSO+Cy/17s3
	xCmK6P+O7S8PCUNr+CI5LdiqbydLfrqI89M8AUl3JN9LnGMTtDU+uKWLugNfF+pSjQX8bS/C+kc
	HLB5x/6A0goRDl0m7nthHi9FwWwl/WqMehblYI9gutDi0PEfxkfEuhzKfH6XfG6R4bb/V48wr0I
	6NPyhXc5iqK9Id9c93PO0WPQ8nKG8NrM7F03KHkbm/vZXe6jLQ==
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr230915805e9.1.1796735676928;
        Tue, 08 Dec 2026 05:14:36 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:36 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 04/13] client/mgmt: Fix length of byte arrays with empty entries
Date: Tue,  8 Dec 2026 14:14:12 +0100
Message-ID: <20261208131421.363040-5-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131421.363040-1-rolandschober1968@gmail.com>
References: <20261208131421.363040-1-rolandschober1968@gmail.com>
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

