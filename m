Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896443;
	b=Ncus5yaoX/d/vYw9sv2F/ZwcVz3MxkWr1Crc1n5F7HOCP8637E9t1qPa48p2Q590Rhnw
	 SMOuZugyWScOwA/9BvPA81iZ8YoIqI/qdjvrmiiCyceFGIlo8l1pupRULSlMleA+S4t8Q
	 9GUdh5uI+tPjFnIlLL/Psh4O7sWXYabOMK7ozgpj/oWtAQxQXlLkcNNPDYTJ8QK/twsEU
	 zZECrE4S7B0ZppY2PgXAfm6mlNrrCgh9oMg9kPt7247W/tvEiXaTrvxbcTa3nzPt4j41T
	 1h3ZfCh3/2UCks7mb/uKYXNSei93GlAtB+1MlgN01YVEfDFJefOyQ+BOkbVFQgz/U+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=DviZ6vZXPqhgjdEUi8rm/9PeEyS2gVfegSl7cuq1Vcc=;
	b=1QO2uJREUKflSxzdoIl5Q5L7gDjkGq2Twrg1r9xx7nsRg8zutd31sAtS3K4c0VjzQHT6
	 ngG40iotrE0pj6BhkV5TlZz6dD9KvrPUSUr+oXplT+O85r3ZGwHKHUW//9bffeggPKj3Z
	 uAK8VIUUjD4JOiqKT/DFEXcAytkoBvsmOJgZQI6u8FaLikdnRvkr59u1MzONFSJQLUlXs
	 GY/f7jX9/d4Kw3JM2lloXrS3gLcUARu2Wxmj6U3sXrutzK5dqAx7lCDRWxRR7Hugv2PcB
	 jfBcsJs06Zg2ac4k9fWXln2eFVHzyyjfaRLZgtflplKIZhfi77XzKTMLNhGS38bDuYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boQhKvs5;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF711606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 23:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF711606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boQhKvs5
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso154250b3a.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 15:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896442; x=1798501242; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DviZ6vZXPqhgjdEUi8rm/9PeEyS2gVfegSl7cuq1Vcc=;
        b=boQhKvs5VQ/dVhU0bS/IAmS5IJNf2x5o2s2Q19xF+S/gQ6YqmghTnwgXa+pgF9+bKp
         /LGkoWl8n/psEkS3MuC74gWpaA0ChJSsmts4i1m/JE7RbarhZHwqYs4vkaHI5p71treQ
         EaSE16KM+BU6p7JtwTwK6l92iHVX3ZCszHgdqqm955Fbdz4VO+L52ytrRApW1+flWtcD
         pAbIfM02TKa5gDiijV0mtHv/jp8JlKm2UD9M3uxfoz3TjRYbRhz69TZdZIng/woSayW0
         NXBzlT33Fpzto+QkR+gOZ8U++2U2aBPOSsbKlnXCWVMuVoZ7uyDaIPisJtJyZozi6APX
         2gXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896442; x=1798501242;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DviZ6vZXPqhgjdEUi8rm/9PeEyS2gVfegSl7cuq1Vcc=;
        b=15yT3Y87M1vOzUxWgi/QoGckKCG0NOzHsHzC6dkrpfFGATXMhfmlUgDqBekNESMj4o
         BPwfVbyvQszKti41b+MQcNcbexeoJ7JSgNDJ3RoWdItJVN9Q/KUorhxTw1jmZsPgClvs
         IbVLv4+3npx6xLEims9jv54+aiTKKIRDFz3U+GTzzCk3T4zYXqH9pWFHN9ZRpsOArCTF
         9uDokN+ioxbrojmIy+cOqEOv00aiaIdULxDK+yyzIDT4ko/d1ATGZz8Nt2pEURzgI01X
         /AyxcTO5Hr2L91fVwbwE90iNr8ifKK8Myckk3TypQzXg1RDK4PpYTSDpk/2ZzUullmGi
         +nBg==
X-Gm-Message-State: AB4q+uGWHW/On2xAebGuhzsuSBZgMEllIp7voa03nGFe5DxBNdMUvHHH
	Tx22WJwyol8UbKPui4nyc+sBbmwl7o8K+LYFxF1GTlm1tCL/kxje7B46V2KG0w==
X-Gm-Gg: AZFdTZdCtPTawClDUAMotX5MtZRBApLbNjiIdTW9cPjSestg/R8RTeUOyxEzvTI7EpM
	5EIVqnml2wDVilA12hXZtPJPrhxh0qYG4YITvzJQZ8entimy0gnHYg1brJudWJlkkAyEjHfrNFC
	jl00ntSBHleSsCVlFuV+rDcjuQlVfZrx8CQSS5ANr0Y044Qq/G7zSFPuFGljl0EbqK65HWu+kub
	DiqQIN6k9f2ksRY8hB5beqwHncp9W0Sh9i19occFpShRRORv+mQUF4K6GYZcEj+vvlYfosx8fDz
	bQmoOMHXRMyLlaqDhGdDGAyIdiNq3d72pVxv6eRENlobnW52LYal8TpfEqly5+e9eWHHoZ/VVUn
	18X143Frw24NvO2CxwHr7l1XFuY4PeiW7oJ5ppXKPl196MZqKDO0duZOd6w/hm9zXVyRdvP3hjO
	sCFgbuwT1zkn5KE2QQwV+9NqS8tgWsU2/6kUvLZi8N5LZYxp+D9wYlj+WsO+MY+S30ouosVSsOK
	eQGwy5JQNiZTmjpcho5gq2WTWxWUe9YEcNS/7vw75WhA295L93/d9oPXD/G7/1Q5usd29DoZFwt
	ddDwzb5CJyWeFEleVQbw58/aAFBh7cgO/6p+OdSw9gv90Wf5T15yMncwyaez7w==
X-Received: by 2002:a17:90b:2642:b0:3b9:b7d3:8d98 with SMTP id 98e67ed59e1d1-3bbbb44e53bmr318632a91.21.1797896442104;
        Mon, 21 Dec 2026 15:40:42 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-113.us-west-2.compute.amazonaws.com. [3.42.157.113])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm5335321a91.2.2026.12.21.15.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:40:41 -0800 (PST)
Message-ID: <6b29b8f9.a8299a71.10b260.87ff@mx.google.com>
Date: Mon, 21 Dec 2026 15:40:41 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8267977430926790864=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, frederic.danis@collabora.com
Subject: RE: client/btpclient: Security Level reporting
In-Reply-To: <20261221162142.1373440-2-frederic.danis@collabora.com>
References: <20261221162142.1373440-2-frederic.danis@collabora.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8267977430926790864==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1250473/

---Test result---

Test Summary:
CheckPatch                    PASS      1.17 seconds
GitLint                       PASS      0.83 seconds
BuildEll                      PASS      13.45 seconds
BluezMake                     PASS      204.29 seconds
MakeCheck                     PASS      12.75 seconds
MakeDistcheck                 PASS      103.85 seconds
CheckValgrind                 PASS      252.19 seconds
CheckSmatch                   PASS      185.62 seconds
bluezmakeextell               PASS      66.50 seconds
TestFunctional                PASS      1459.36 seconds
IncrementalBuild              PASS      219.48 seconds
ScanBuild                     PASS      719.05 seconds



https://github.com/bluez/bluez/pull/3085

---
Regards,
Linux Bluetooth


--===============8267977430926790864==--
