Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150394;
	b=K9oO51y4CLzI2fnuTki09KfehrW/HqFzMS23FV81O49pAYNEJXdk+J5Kx9FrbxuCS/he
	 TidMVxfx6Q1Y1JTJsjy6qDIEazg/eIQJMGKX9/92XPa9hYxmYTH/v9/HhtdklwId+vb9u
	 EtkRct5RFES67NTwPdPELqt+sTRUFhCZi5mJ+NMWJ26XwWgrtiRYinOMZHyd6RaU9Qb/U
	 rZyIz/TmLE8OJIgGSaCpv+wq3qoc/woQ4fBHpfkHd1/LzaAg3MRlbhATJNA2LzxiLOPA8
	 uOZCeaehWsZwubCPvH6vOSA3U6fQXYjB2Exerv89g9LtgLSdbvI8oiNGrbHm/nEEsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=x6xq2GWqxhxJPUJauaVZ3IPo74JyI9LJumlYo7Yg9kI=;
	b=tA6rsPZwomU8bEsB4/B1GM64PeYfb5XqBFkSOkETxCg/zNRcuiRlJr8apvcYafKHqbl6
	 tD93ovrOJQ6tqc/0IpPojiqquJGULZibxQy1E5o/XNNMf14/jLdrcE5H8SBoSUxhj31Zg
	 Q95VUtnXVk7rtSyh0Jtku2bN7YqyhcDw8xXG9lI1qA80tCjYR7N1U5pTGvZt1mCrAZ1qk
	 nlYZeZTofsVmtJf5RRRNGPfu2LmW35UFynpte65OUljoHd9HYyumXaoBXBUkWAThlRmkB
	 aN5SaK1wdomVKtrj+Cw7OGlFJqxUZRIbQoavoRKDS4t504XBqE5tqvZ+qLAej8ealYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9rkSSQl;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6BA606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 08:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9rkSSQl
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-70b875f6f13so2858251eaf.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 00:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150393; x=1797755193; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x6xq2GWqxhxJPUJauaVZ3IPo74JyI9LJumlYo7Yg9kI=;
        b=F9rkSSQl4759Dc0OZ8krJw8yIsm1l6VjMduxMY+0wtO3uiUMEMQANMa934MHPC0+LQ
         2fHmTCIzkFk+eGafRNi11wdwZhjbKGqieBD/Bbv2eDv52LM1nZ/29eVDsufAixhvgWU1
         gR22IiqtzZE6FHRR0dR+GiYElYha2uc5IyrxaPyrDCgRxNFa0h7uMdwT/9acDXfouada
         Lt2avJFzeCoIYvwl9pJHFA/QSnro+6O3tN9HDpRvph8kNwbF1EnF00HKI7n0qQW2NDeH
         qCKaeYDnjfZ+3zyRTYUqQXfO7omAUPh8St2/D8tZUqfjsZYyvbqi+nCkwhR5Btwza7YT
         Dhxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150393; x=1797755193;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x6xq2GWqxhxJPUJauaVZ3IPo74JyI9LJumlYo7Yg9kI=;
        b=09gyAADft8CK9+vwt3lLCO7qPlTqH9nq0a7w7Dy4c4IEkftOE54Di8L9/IbpXLXDMg
         FTjVzQtZm5xJvOuZIZlrP3UQPbRtRkX/phUjH7kHktotLpMRY72f+4Ak1LyZ4jh3kK7G
         ytqi3scMk9GvcQBmfEXbdwV5O2UJfSa43jKlycBnDE6vohVr9JEAGdce3xePRtkx6Jt/
         RtoRiVCoK831ULHXPHhXdjBLWx8vy4NxVQujA3bj8k4AakCW7roPwsHwM8c3jeECmyui
         Yx/u/LHZgC3tifO5voiW6QPYlxLYjlB9VE93QL3eQQ1aog4OtQXMcINJZ3Cil/udSoQN
         vJ2Q==
X-Gm-Message-State: APuU4Z9kC4yT+OosGD0uABEbJ9A+6lZXN7Gfs7BIcc0v1VmdRALKCaO8
	lJ9H9m0kzUb+Txg7XEepnOXVwWUd/d0XeepzF6hqjy18oI6DiCc2XO4KnQ25uA==
X-Gm-Gg: AZFdTZeascH7bYLXAPyQhIJicoNz+7VJMeA8YzIFQYIlZ8HzDQKiC2HtQCjT625SYZo
	/wrPa3mOMxx0uSaoeKmdx+1YRxck/Za1PxdwZURCm2WQBLS3t3F5wZDzt8wgg65ULzHxZrOXpAF
	BPLVxnUcSRZ+GS7BgkPw+jSDhBUwyPZKZ/f7eoYUdW8AAI9ukCyQSYd+sfGvNqqQuLzh1Hd5Lq5
	AItHViueBypDMh9qwfqJAr1onn3DoZgXy5eZXf0tVcWeYPpKI4GJzXMbCHrBXV568W6UV8fXTAl
	XeU+jhGd5Jdz+hFRGxHL9aSpLzhoMm5BQv2GpTswXEsu6cBq6k3BlXNC4aOWpD04X6qD1PR8J6V
	E9f/AlP175anAK1FGInmsnvNDXf+alZNOPVPljvZw2f9SPYqYOz95MJL3PgM2O82/7/07723PZE
	us1jh49wRsNr7ViRmLWJc5Eur6RMGlEa2hPGgx7S8hap6cpagwXMCbXqkkESmcnWSadL7bbDQnS
	smmBlPP/x+W6Ug4QsvCd9falw/3z6uhkojHfcHhDnp8W1Kv7zX3soRORRJhHhM=
X-Received: by 2002:a05:6820:1691:b0:719:204c:fae2 with SMTP id 006d021491bc7-71c5fb9c0abmr3508723eaf.28.1797150392808;
        Sun, 13 Dec 2026 00:26:32 -0800 (PST)
Received: from [172.17.0.2] ([52.165.86.113])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dad5c18sm4037525eaf.8.2026.12.13.00.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:26:32 -0800 (PST)
Message-ID: <6b1e56b8.f3e660e8.1a8a0d.8f46@mx.google.com>
Date: Sun, 13 Dec 2026 00:26:32 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7254321525942050162=="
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
To: linux-bluetooth@vger.kernel.org, slavabirin1@yandex.ru
Subject: RE: Bluetooth: btusb: Rate-limit corrupted SCO packet error messages
In-Reply-To: <20261213-btusb-ratelimit-corrupted-sco-v1-1-1673c6a0217b@yandex.ru>
References: <20261213-btusb-ratelimit-corrupted-sco-v1-1-1673c6a0217b@yandex.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7254321525942050162==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1241496/

---Test result---

Test Summary:
CheckPatch                    PASS      0.51 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.24 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      18.88 seconds
CheckAllWarning               PASS      21.69 seconds
CheckSparse                   PASS      23.58 seconds
BuildKernel32                 PASS      19.03 seconds
CheckKernelLLVM               PASS      19.44 seconds
TestRunnerSetup               PASS      441.21 seconds
IncrementalBuild              PASS      18.24 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: btusb: Rate-limit corrupted SCO packet error messages

26: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1363

---
Regards,
Linux Bluetooth


--===============7254321525942050162==--
