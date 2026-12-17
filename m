Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531648;
	b=HFD+HCSu1Np4U2f4jyujPnuvs+wc1POs7hfe9vuYdZsnyHyEbJFAssD3Gx41Hyzp7ubu
	 IGwGB1RNJT6PnBHNfH8832TXtVlGDOEZ7l0mAjgg9Z71qs5uKKsrvRI/owrwL+Cium7Qz
	 v8tCH16LDJguV0ei1QrpQbLwK4+ri9cokaoigBMx47ZO68v4SeADbZoqDYQjVVNcD6sQ4
	 m5rFLYhDIF/YXN9IrV+CQ9ZtWNmWYlbOvgQyWs/MnsQvR0Zbp0krSHb6LE7fx905YSybN
	 dGb7NA/5zPDLSg9f9keu8ilNvEJdQbZ5lmz1Q0ALbY2BluyJ6lthT7HqG7dj38KipXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Iwfh4LGhoFM6ZWkbefy/+8CdbksOOXkyskjLBRoXln0=;
	b=t8cbpmkggX8IniGYC+cJTUr1hKoaY5u3e4of3sPklPSxLq1ZXHANd5ZvNET7HL3P6WkZ
	 rb7Blc2FyhOATROY07fLxbAGWso+ly1i+773DAKxuUub9ag0BpWes8niMSorgtkyHdSvm
	 Mio9S6BSi75ZJW8iuQNETO7AYLBKgf0yU2nzXS6Nzf2DASRwymo2fBfHgM1FWhjOO8FkY
	 5flih4BrDVGPZxilhndTEYIhmNtfKgBCiVBc1VxZcKE3UgALM2B4gNAtT/6xZ/UITyqdn
	 DvZMQ+hVQvDZcWCpkyhZISSXWPRCdKsZYEXFZoW0c04dmRVNW9AK0zdNg5DFgii6K1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAgueeX0;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78938606A32C
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78938606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tAgueeX0
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1c65634c3so214475e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531647; x=1798136447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Iwfh4LGhoFM6ZWkbefy/+8CdbksOOXkyskjLBRoXln0=;
        b=tAgueeX0JUlNScx7GQkxxMmtIK5uBPcLVwJE0WLdewzElfyVCgph9kqwDNdv2yisSu
         8XMj5iWetoVHNwNfvSK/9Co64r/Nj3cqm/bvuFqb+4PCoBSQZBeD0c4jPpTsUoDReiIM
         cUFG9PlrBvptoMYuxAwO7DzX5Xjf1KJuebCshrA5uLCFOyD/VoaJgPgNV6r6lfNTRRBE
         aHkd6FMPRvatfsfKd5J90j5kWvxtfs3kPwSsVlF4t6n5k6iZIhrbhGh9oBd3XKYBQhHU
         vPMB2YeO2K5ZBREBZbH2bKOIv25sA6MHRL99b+Gp4Ne+e36YMQrg54bl+QrJ+PHsWwCX
         x8Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531647; x=1798136447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Iwfh4LGhoFM6ZWkbefy/+8CdbksOOXkyskjLBRoXln0=;
        b=Zs78+aXbKeU7Tfa0R9HVcaPWfwPOdFwRTS0iXuUW8J9pA9N9jKZnGNx+muagY8skhO
         RKJi+JpWllewVxVVWnUhttAQ2UiYEwb4CE5ww0O5M5TJFw2Fcile9Zgrt9anC7nSrmqe
         KTFdW2NoaQ8MZ/pMBEX1VkZg3R+/YhGWGJ6BfB3Zbr13jpGzZdibDmoOO9nuONDFuXpR
         UV2uJnqGxNLE3kIFdnhY4SLbddRrxy4GAzSoNvTw0FUkRdv0m49x5WwgEIVs4AwubIaa
         qylQLUhVQfDiD78GpKgYg8uxm4+mIo3vWTKPEMAufvO9h+ADL+3hAZ5d8l3yIdVQgNQP
         bzZA==
X-Gm-Message-State: AB4q+uHMaVSnQgYEQlG5vRKf2Cl54lHQ08CaTWMh51cY8YBUcJYmIhdD
	i+P6r7ppkHawQ80LTer6n7QAaELUTWYGyeravRrM1ShCREKMNyh02GIz4mzWHZOCp0s=
X-Gm-Gg: AZFdTZdwmgvu05fW9VHA0LHtGLDhXWmQj+yFl1aFMjtZdeJvvklVAUULZyeuSI50RQz
	TaKZxsM8MoPn5bLAeCk4hODFhHQEPKfFBrLd/Lbw5A3fL7lRQ8PPqsZdKF3gHd3evGBClqH+736
	nH9S3jNhKfCaIH4wWRp29hLdaJdDs7CKAfY0ermWYBjXsMd8gVy6R+w2pp6gd6M4/P4HJG9OJZ8
	U9T+AVnAIxG4rOx9N8zO8RkkskbDqJHJn687i7LfmBCCPBUcxMZuxF02P7e8L11SV+pkSZmROF/
	R3Gf/MgN0VDWF8z6df5mf//soc7PS6izLy/CqDQrfGdkixNCr7niBglaOk3T8SQqATtfRHcnO9K
	OXmIAxde1phqf9ZnWDkcAlEKd6BjYOr56h2BjNY5o2It8IHazx+kyC+1A91jJB+vTmmTD7oRnrv
	CT8KM9SJFZ/27Cv/1zefTPqbXi5/+UdGWIU/NrmlsPSXelSpZlNB3M9OXHFsCbVDcJ3Z4Rcmrj+
	bJ0dx2H/acaQ+wo0CuNej7LNxcGy7bMIV9H7c6iIT6hNOBaE0WG8Tm/AnWksikScwLKiMgBYvFY
	TMR82x+zHoWejW2zANP3idY8Nyn4g01utd6n49D7v1FcboRi8xFKGBw2OTrjpd2mF/Yz7x05uY8
	HbtoIz1SsAU+2VBYRpPxg6lcl7Rfs3geoYihWFSJqhY8W+wtGhgV5pUzxrccuLXvA+Sr5Dy3b9B
	t7
X-Received: by 2002:a05:6122:8d2:b0:5dd:bc1:93da with SMTP id 71dfb90a1353d-5f1bfb91d0fmr1473572e0c.17.1797531647532;
        Thu, 17 Dec 2026 10:20:47 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.46
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:47 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 08/10] test: functional: add early stop of bounded BR/EDR discovery
Date: Thu, 17 Dec 2026 13:20:31 -0500
Message-ID: <20261217182033.965384-9-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182033.965384-1-luiz.dentz@gmail.com>
References: <20261217182033.965384-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Bound the interactive scanner externally so the same client can
stop discovery as soon as it finds the peer and query it before
the deadline.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_gap.py | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/test/functional/test_gap.py b/test/functional/test_gap.py
index c178c88ca921..47e4b34b16a0 100644
--- a/test/functional/test_gap.py
+++ b/test/functional/test_gap.py
@@ -236,6 +236,25 @@ def test_gap_discovery(hosts):
     assert info(ctl0, host1, ["Paired"]) == {"Paired": "no"}
 
 
+@gap_host_config
+def test_gap_stop_timed_scan(hosts):
+    host0, host1 = hosts
+    discoverable(host1)
+
+    # bluetoothctl --timeout runs a single command, so bound the
+    # interactive scanner externally to allow scan off on the same client.
+    exe = find_exe("client", "bluetoothctl")
+    start = time.monotonic()
+    scanner = host0.pexpect.spawn(
+        ["timeout", "15", exe, "--init-script", script("scan-bredr.bt")]
+    )
+    expect(scanner, f"Controller {addr(host0)} Discovering: yes")
+    expect(scanner, new_device(host1))
+    scan_off(host0, scanner)
+    assert time.monotonic() - start < 15
+    assert info(scanner, host1, ["Paired"]) == {"Paired": "no"}
+
+
 @gap_host_config
 def test_gap_timed_scan(hosts):
     host0, host1 = hosts
-- 
2.56.1

