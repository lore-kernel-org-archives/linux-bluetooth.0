Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636764;
	b=Wc9RCUPND5cxZr3Cp25MhmOuK+gl+WdvoHUK3enfiju07+vYefZHqZVu3HKJU/upYetc
	 oh87X2+GUmvmzaKSgW2DwSncptO361PBdZgefVZHxxoWKO/jZfvqoauy4ClC7NXr8TuOL
	 ljW1Bo7u2Y7dIWqWfovV8/ynz+knulpuVX6K71PXQM0+DEGBIyrkht3F3hMWcqJK3vrzG
	 IE7w9ARxogRXgr0ANncztHKkU7YE7hRXr+bfPI3VdbCXBy0Pdppx/YwsrfXF0i7fhRJfn
	 BwXbojiF0XwzCsvXjmIHg/xqU89H7UrKR3fzC3UWL0t797GYI0UmlTa3t3maGOisznw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=z9wFP7OEawgNxfoznK7IhhH0VyKACMgYtX9x05SWM3Q=;
	b=yjMvT5TnfbUJ/Ah5TQoJV1ObG/9Hf2nmQgj8MQKkzys0CkkoJdeHHCZlExSTELtWFRr/
	 YsFCMRyWldBIt6/9sxjscpnlUH8sqfsRE1ZtEXWy2XmfcZlvV9igyBlx1bghTKY9oxatP
	 Fb4Ca79FgeWcUNgMkU4IlP64Guo73zjuAIXzmXBpaF5uyxkzOb1oPOge6sDaU7FeFgI4P
	 FZNmWyxDpcyJKM5VvuLRnkVsImU802J8J+rB0UCRAvJIOgGXobNUznTU/Ckv4sQzTwVa8
	 A5Np4oYgoUUHkKz826iVYSSATEpsAzfhyujYyNxeS7hixzbnz/7CV8n0szbES+QdjqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ey/wKgzm";
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000F3606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 23:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 000F3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey/wKgzm
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-57148b8ec14so956051b6e.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 15:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797636763; x=1798241563; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z9wFP7OEawgNxfoznK7IhhH0VyKACMgYtX9x05SWM3Q=;
        b=Ey/wKgzm7rK4gPlf9UAQHGPirJ/DYsWQ2ZKubrfwbq8yZ21Y2Cv0bTlQJH51ZDWAgh
         xTul/cbIJjbiu+4w2E0PStYyfLjm2DQYKz5mvvOdIETQrDXRsAStBno4f+/hH6v/WgEy
         hhivIPCkPWdhoY2OQVR9Lz/uAX6fZOdKYPKp0EAkLaLqjePwJDICL0IMY6V0K9BqWzXG
         AmHJ79nF/ryfv97cB2RJPiNf8ENhSR62N662oW2f3sGtXCFLn2GubB2QX3Nhkb56BCdR
         /hM1jZbw3jy58Nwzy4BrFzAWgJBOv6kmjWf9EQTG5bvQD1M2zpTb1zBylnFlVIRxk6Te
         Kw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797636763; x=1798241563;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z9wFP7OEawgNxfoznK7IhhH0VyKACMgYtX9x05SWM3Q=;
        b=wSSy9UPbUqY5FRqGkkqyNCYklNYWNBt5+M+gpIrnK8YoH+r8NiSvuYYSJt5GJCFgH1
         DkVy0iYrzi51eH8M0edC4h0ToTFIClkD0IPeoYn523stOvJZQuzRozSuGz2Qz4/Je7J3
         x2Jpk8kuzh0aAt3REhAqQcejjsKTuBkDGN4pJANsrnK+8rEKfLE5Cei7PA2c5+DAbMvH
         jMtA0yPm4ar1584rf2tF1Yn3sisPSsIEWRbp6BSEdDxKI2PNbS+PtxTjmEP6rF7iEKqr
         OFWzBtHH3WTIeFBTEfQyIFLYEFYqWTzEP8xjbA4bauaFGl7XHJBsLEpz3vGbleNp4Zmi
         XlGA==
X-Gm-Message-State: AB4q+uE3R9OgWUsTRTGMsLoYhiYrG+XXTXVa+pemqNaOqcZv9aUxk0OJ
	a+ZXSwvyVBSRT1N/aXhVLxFMJ6NF+Z/SSar70MzglLwGqoQv2+BwcZFmSg4Zyg==
X-Gm-Gg: AZFdTZeq4ihItxu3hhbqBbet6AKYem98aSIIJsBtGfv/OxmwizSG3+A/Q5I2JekZw5A
	E1GTLzP5JFjwJA5NQFyAhSx/Wy2Qy9oiGcGT8laIcCsh2WzxD1C3t5IEHLgsnJwcb8enLNiQ06D
	aAfrDK+jtQqAXq+IKFlIkZuuO4esPb3rCj/k+tdKLouObpkgp8sZrBi578F+go2xsFHdPsiVCpZ
	KISuj5utMSofHly6eD7YXM1srHHtVShNHsjpnrPdxkRhlkjKlJsF1R8GSop3VRG2/OKOf1MHIoS
	JNUhpsT1zqmHTOGFbvJ0Rj3JS2f1eIv6Ucgn+lUl/mHnJSNnT+gTZ1u06tQeaknBDuIxtvqL9Vf
	YtwdzTtZX9lmlyvdKOJpsjMIfwwEjPEJ1kzppuC87f/AIRv0p2FB6zKZYrUlpR60n/Qdd3mdOL1
	PQiIvfj0a3nrzQbpOf2PbqlGoqHY9RTmKiKdutDYoPFaL1M5s1fySwka49GsCiw3FA/wMEWLP4U
	EN/fFbmvacGz2WSkGUWOX7xyqdQ18FzKxP7YAYbV1Y2c6uGOAYNLuA+4M4scM4fGb03dwyDk5gN
	g8Cl/0Lwbg==
X-Received: by 2002:a05:6808:244d:b0:573:f2e:2c17 with SMTP id 5614622812f47-58542f1e35fmr206571b6e.45.1797636762908;
        Fri, 18 Dec 2026 15:32:42 -0800 (PST)
Received: from [172.17.0.2] ([135.119.23.212])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5831a06e98asm3559291b6e.8.2026.12.18.15.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:32:42 -0800 (PST)
Message-ID: <6b25c29a.29e2061a.258f2a.4afc@mx.google.com>
Date: Fri, 18 Dec 2026 15:32:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3550534453059751007=="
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
To: linux-bluetooth@vger.kernel.org, deepspace185@gmail.com
Subject: RE: net: check linear skb access and type Bluetooth reads
In-Reply-To: <20261218180609.52-2-deepspace185@gmail.com>
References: <20261218180609.52-2-deepspace185@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3550534453059751007==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: net/core/net_test.c:1928
error: net/core/net_test.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============3550534453059751007==--
