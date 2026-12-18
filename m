Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635334;
	b=hnzJMKVao3P9D5VgEr01/9SXzbkfuYbtJb3P1dkEWY2/BvxMMRyamjG1ejz5NAXfxDWw
	 5NrObM8MisvbM6kM+5MJVVlNybw9MKPfsy8pn6u23JT/cKMyV/fURpNm/fCWVmhgQzQVE
	 Ps+U88HBHwo0LwN6OkqsO+xQU0/9TP/vbl+6PAv+na7XzgGNyIceDnOAMmOgcUWXmzhuB
	 DwjmM942U14M4Je/CVoXpFTc/Da6ZHQg2bpLlZM54mVV48gHwkHXCRYeLJtMqqiOS2TqY
	 uh2s/5yn/93xIW0Pc6yq06cnIvYHMP5wdJuqJDq6sBL4gxMRvrDHCj35WU+7qX4EvNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=g9fJVQ058n9fuCtz3y/vTHEeoJOZomoQH0/nNTbmKUc=;
	b=4VGEOvOPNwtT6EIjCU2h6K/xmXh+63Vl9KWgO8gTATJ/ukoE85LdbzBNzsDpoKAmbmXB
	 EFxlZDuWsJdyLQWGZxoEA/Xxy7eYQA13BLobnfPI81vNw5/TFq3hB3bn8eH3hRlz56Gxl
	 X9PsAQZv8uwsVH1okUw2zegUIGw4mv+1nKmGbBbkE5mjiIoYJZWYxg8bDpu4v2DhaIsZk
	 SSdaNswFYSBqSmG1ZcC5px6Ev+ws82sM3sS/+3H06ej4Sxn15j13qf2f2TvipOECGeLDW
	 GCca2QkBNZ1+1DWbFzIxt7JB/cToqJVvbHmT8UEpXYilgmYy8qa2DuQE83rKl81VPaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/GRpm5H";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95104606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 23:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95104606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/GRpm5H
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f2f2edb19so217385785a.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 15:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797635332; x=1798240132; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g9fJVQ058n9fuCtz3y/vTHEeoJOZomoQH0/nNTbmKUc=;
        b=R/GRpm5HI86hm0mDdVOyb7UzBRjjf1GlsGVozHv8hQUu/ZWsMuN+ZzfD/cJ8X9pQHX
         mExB/L1Jv0PA8FfJUwzfigmiwZKgOlckP1ROyW8olyO0aGMaka3EfuZKyGg7X6zpthtQ
         Sa60iP36mpgOTgaNM/451E1p07LHC9pCnIAXjbGNXVD0uUoFvr4XPvKqSYv45sXHx8nm
         N41d8AUJAbjAbJydVjhhWhYbkZR5VksHgtsKzF0dDi6zBgxsuBOPvMs2gyVfi/z5wrMG
         Q+zNi2fmOcPKnNM3as+YAeyN35rSCJMvgX2jZz1O/MoAYqvp2hzkzB1QKXsbi+g11Z97
         D+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635332; x=1798240132;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g9fJVQ058n9fuCtz3y/vTHEeoJOZomoQH0/nNTbmKUc=;
        b=X1pGVXaPyLq5G491FXX5K5JNRqX9hw7dUfettT02TwSpfOQLwInFK+iBmV84Lsr7nc
         F9rDbLPwyLoPqtgqgsGyIdvHmtUUoW2zvZTFLd3+kefyd/F2HccMPm6WkiKl6fGixTvF
         jJUlgLhCoUJghQEFc/Wk63VOP2GO22INDLHN5HH/PkPL5m6lXar/F1Di+HGVsYjvYQ7p
         jhcRz0Gyc3NQrOVoxCjn6zW725j1YiMcWJG161ewfJZK9Pe2TytYBj3tLb93ml7m6SP8
         rvEz8u0A+Sc4lLjLcyAKGNQAOsmbK41qbUAMwLLYp22zVawt6Uj1N0+VU+dZ3tcE2b4P
         9vxQ==
X-Gm-Message-State: AB4q+uF0aUKg9kzABAho/Q0bsBBpy9+5bBZ39/usaZac6asS7OgZJJg3
	rKVR1CeuggwWcSHtrqA55LIDMEtLiNZLR+UZuZ/5zi08y7l0WOtNvKxlizGwlw==
X-Gm-Gg: AZFdTZcMSgwNggSZz+K+ZulsXWhvCc2J/m/9T6mIGq+HkVLN0N8PwjKGK0Bn2rlrUfE
	7HmckBFAQS5slhchVqIIeILg6kII3fwvF+H/Kwq09hIRAcHrAg/kn5zOs9VJkALQLFvAsIuwxsN
	ALHJZdeHSmlKury8sNwjIgjRODQ9sWQm6XA2K2Lpva3gVDk+ml7wPCJHq+Gxf6PYmSJqB/GX0lR
	p6QKlTvJ2LabGbhwsfDcbWsfkAUUU5L/3co0+uMc69Oqrw/mxi6ZIKnRkWCaX6YdKGSeyjG6xw2
	hIjI/aOU2lcPlKShUMtpiNqqWHAFFg/8fPlUk74x+t2a4S62+7z/IQrf5C8xdr6HsPUQb3tX5+d
	oXOkp9idrgrIVrSob7nxNF63l2vsEIvESb/Wyj+6wzwtuM6gyoWR+HbfybVbL5a779CXdeXze6l
	7Ljggq6HfFwsqwGBvZEmwjsQxQGRafZlGg1L466IiaYmVT+8zwexl9loAr7wqaNv00GURdzTIRp
	KB6BEgbM/9WCVoIoBpcUml2nmIN7oJfuofeixZu37m0rT9LcS1ExL5LtWH4kJhcUcWT/IBA3VNc
	WGGTkiI=
X-Received: by 2002:a05:620a:2941:b0:949:a623:515b with SMTP id af79cd13be357-951dd5b7a68mr11536285a.22.1797635332426;
        Fri, 18 Dec 2026 15:08:52 -0800 (PST)
Received: from [172.17.0.2] ([20.49.63.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm1813785a.19.2026.12.18.15.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:08:51 -0800 (PST)
Message-ID: <6b25bd03.ddfc0604.3a13d6.3e50@mx.google.com>
Date: Fri, 18 Dec 2026 15:08:51 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5903605899991011441=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Fix broadcast discovery after unicast playback
In-Reply-To: <20261218172502.2092634-2-luiz.dentz@gmail.com>
References: <20261218172502.2092634-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5903605899991011441==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1248336/

---Test result---

Test Summary:
CheckPatch                    PASS      2.09 seconds
GitLint                       PASS      1.53 seconds
BuildEll                      PASS      14.26 seconds
BluezMake                     PASS      184.29 seconds
MakeCheck                     PASS      13.10 seconds
MakeDistcheck                 PASS      101.23 seconds
CheckValgrind                 PASS      234.53 seconds
CheckSmatch                   PASS      184.64 seconds
bluezmakeextell               PASS      66.01 seconds
TestFunctional                PASS      1495.96 seconds
IncrementalBuild              PASS      195.19 seconds
ScanBuild                     PASS      649.07 seconds



https://github.com/bluez/bluez/pull/3077

---
Regards,
Linux Bluetooth


--===============5903605899991011441==--
