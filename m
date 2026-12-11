Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005876;
	b=E6SARCMuyH0q05IEO//adZZ0NWY5+Lohw+73aaHeSc5Ave4u0+bM1J/5lvQVv2kEw9N9
	 Qw6i/E5N5/PuYRuTGRdGgFPNLm5FJi3zoPT4FCTHRSEBVc8wmtzTUnw8F6DbqN/IFLFGv
	 VhM8TE09ihswnRYdaY3RWVnkQqomT5Q9ZINhNvSh3FgsNSnqxxi1N+Ha3uN6kgj/nXdAe
	 iNCkPdgL3opDlFqU9d0UWmZSw7PxAVNR5Z30KGT68Y02JRo6xDXEgr6RygFLYSvw5gz5J
	 BAHfY1JTwqz4FtDhgXTxMcV4m/olzCeLwQBsQPtZRxHoM5tWEWOhZxaJQQwF5TxHH9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
	b=illVLjDXQcO0sgOyFSWijwINqpi4kvEC9zXseMDpUZorGNSCWecXCF2cB2y6wKFfoVLC
	 0ijzuBef1xP79wdxPQY4f4heBId+nfIudKme9ZalXcYEglX5NymIskrOw8bU72E04qfB5
	 mQYlPUXY7fJp1vWTu+DDIS/4bMxuuU8qO9uSuIRBky+zsuyvLf/pN0FtCmKUAknrRDnH1
	 w+igip4g8z754NXaY560Tptm3c783e4T35supv0y3zEIPhS5BLVJ5RHQWwRfNU2CinqLh
	 yVbW5wBQLMkyT5nlKwOgorK9nOoLOYU3PMHmnS/PpCVaaskawNmiFDB4QB3xZ8Rf4+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDawgByh;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A75606A330
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A75606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDawgByh
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e0b1ee864so335503241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005875; x=1797610675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
        b=rDawgByheFScS/6jHYGNsx/0O13yt3BskzGfJib+H42UW3YTBUdl2jcT5twl0l2gVv
         l299+E31jro0vQaciXRdyORIjSLuECB/KXQShpAhOhZVBKSB8EkHsVYgveqKMVb0Z5lP
         NvDUwiq3L/mENQk3spcNPUTrnTb43elcynG1cZoKElPMBR6G/CenRBbM2Si4jqmw7yzx
         glz5ZV6grjVAivnch+Y8reIwC4FG0S/5OZZxFh0JJ8P3rwHyN/TJnjLCsq2QtFkFebuQ
         Rr6BQfEV8lthKS6nSuCoZUV2fZBhfjuT7UnDF0X7GjLGv1OHemy8Wh4F/3GNhxdOdtGL
         Uqlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005875; x=1797610675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
        b=NqzGEnHzFbYLef4QRfvkRqvf2SLvajxwwun6C4eMpfQf8rxGs0ltYn8I0TMgL+SduC
         YbY8yN5vWJLl01aTcMMFc960v0CpHK0YBQT/YQIaeWfzZ7CUt0YwzsPHnw0arZu6jkkJ
         Jt0vzgSVgluRa2pfBH+UJaF4DLW0bXmW975KrKvZNZDCI9BBjVL1WXwTQyIgaVk7Z184
         WeIaG5Tc8umMdOcu36VTrRiiHoL77hwnj5HYx3jz5Qb2qKXb4aRltA+jtV5GB4M4Lgve
         4F/OkGzCReG7H+7VmUEMgWlVl8d5jCR0SNziILQLVE1940vZ29vfytbUVDZ1YN0y4LFK
         Sa8w==
X-Gm-Message-State: AB4q+uGAqJNg2PHhJ5hnR34OjBGzzfZqDVheYcgvQWmuemZu5KZ1TIMq
	rgPzQ5nzOp4lBvEZNxBu8R6dJGMnaQOpwLZt7XVnkj3FvbIhAWrQyUjG1FhDwQbQ
X-Gm-Gg: AZFdTZe9MTrn15ka0SJIL+kdEUpzDt8zi1dD7rqj1UJSoQLZsfxR11brt5MZubQjZed
	5tursdI94LUVOIR07ZgDz2KhtPosPgz7xrVVW7YRM9R3QgrW39dtR+W51Kvaf3EpIMMpu0opIld
	Gpt2PGiJjHy66eCA64PGmJH3/cx1IRc3JQEDd5yoUt/7hEaqmZigXkSxrJGOQEWmVKhFBS+YxA7
	iD2tFxHYFTb5WPu9+r+HAWJ98EwrnxLpo51wdJRwPNo7RT8d1DLkMGe3cMKERYVQkXxJArdsuQX
	wRs/f6hgaYxdSYdjUjDvDYsXKMAZ7g5D6AXe0EpdWzB2VHLUThOTcK5X5BzPJOqyLao63LjMVhj
	TYH1wZnV7qMiWKAQP9L7WXJmEPiYs6EcWMgszTIJ/nyC0f7OlwpPcvCHQHHt0+IeVt0o1DXchnD
	iooVZShGYo1eUxfMBV40MibS41/794QGaAqVzchBvMA7hZWg+5Ck5aqKsjuj5Fg2coPSynjHSTJ
	HlmOuDQ3bXqydlo/gotaamMruuTkQxVP3/u15DoIs88hIpc2T1YC9Zhs0TB0+PM3+/Cjii8ComY
	ucPze5gP81Mv4wxuOyo0w7EG++32t+xpWqZNi2DnGAp211iFws4Y0LZ78eWaTSjHXEMyboDC6MI
	cXcQ57A6VwHDZwkP+zt91hEekGJRQ8yX12ZQyvTm01mdLB3mRMPjdWbk=
X-Received: by 2002:a05:6102:14a1:b0:7db:1bb8:5b08 with SMTP id ada2fe7eead31-7db72d62696mr2768385137.2.1797005874737;
        Fri, 11 Dec 2026 08:17:54 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.17.54
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:54 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 02/39] doc/functional-testing: Reference functional-gap
Date: Fri, 11 Dec 2026 11:17:06 -0500
Message-ID: <20261211161743.4125097-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

List functional-gap(7) along with the other profile documents.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-testing.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/functional-testing.rst b/doc/functional-testing.rst
index 371258261fa5..5ac8e982dfd4 100644
--- a/doc/functional-testing.rst
+++ b/doc/functional-testing.rst
@@ -16,6 +16,7 @@ are documented separately:
 - **functional-avrcp(7)**: `test/functional/test_avrcp.py`
 - **functional-bap(7)**: `test/functional/test_bap.py`
 - **functional-bearer(7)**: `test/functional/test_bearer.py`
+- **functional-gap(7)**: `test/functional/test_gap.py`
 - **functional-hog(7)**: `test/functional/test_hog.py`
 - **functional-mpris-proxy(7)**: `test/functional/test_mpris_proxy.py`
 - **functional-obex(7)**: `test/functional/test_obex.py`
-- 
2.56.1

