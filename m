Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044131;
	b=hdQBJQWp1bjta6AFP6koj5jOc8TWazOf6O2Tn8PiqypHoTHgG4YiGzw1veyPPYFrp7Jc
	 yVp+vqYzb8HXBlc0+c2hHsty+yGwsRH3GYS8JZuxD0EQMC8UmaLoAHNkum+Q4Cpj3MZI5
	 nSyEESaKcmzO/nP5SuELUroQ559t9T8i7XUzXQhqKjFCGOTdjd6vnOil+CklsmanTKYvg
	 ttD7s2VwK9A4S8x1Ge7HqxHoQpL4DxYyewmYz1ytXqs8b9y/+k6VYdgdbWvnxmb08YdRu
	 w/z3NM5l8A/BNYUWJVo3ApMOMjSiGu1TaK+ZC65BQamAhvzKZjpsMo/6CW0a1mVTPDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=v/vZP2TRvOG9yiOtoxnlDr2TO3APwWgYrtee4o7zrII=;
	b=m2I0cE7Ow46zXgxMqcrt6UL6aPJ8BGPS7ZdDceD2oCN0HoyCa+ArhA2SsgxOrQRhlilb
	 SEYs8lmnfuzZJEWS/hT+EhpqTwzZNWAyotHqk15MFu0wPbE+zbxS5Vw5UvG/Zhnl/KS1C
	 G9WJr02jqUy72rq+6OA+xe+U6e4lz98dg/cNEfBIK1wZ8vGWUG+RnnKc5/vD9Q1sP28TY
	 GubtfQ8Uvvsd3HzrGHf2Tnj0sKbmpuEmMYkO9L82oK1niLpbSvxDjmrsH/H70tG8ANDb4
	 InyEfu5FmQmAbpRWi/WzIE+GsdRLK1vOrUmIYUbN58x4TYUVIEfsvt9xhjDnFZ8oFpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K81Mzh7G;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AFB606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 16:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K81Mzh7G
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9264d351a2eso14141756d6.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 08:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798044130; x=1798648930; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v/vZP2TRvOG9yiOtoxnlDr2TO3APwWgYrtee4o7zrII=;
        b=K81Mzh7GLq6r/aybMU7QZAe8iRDF6yZQd5wyPJB/80xbUErlnZ4rQQvm7KKI4byW79
         IxE1EqPpOnEZkun/kEXb7M9fy7ZcbZLsy3g37YZbN0tO4EzvOpsukXQGsnL4V78phXXT
         jrE7J93vLIdpWXXemsd5HF8XwTIffH66ylFnvW9C/Pln2mbQ8y0yaCrCQSECU8FBaoBj
         hM2n4cSdWMlRweQhawhaKF9ta8q3j7cgSG8mSUPCZK9hJCUYXD+RxPE+EoEw6F84DRiY
         59T7y+ATJJmtjfrfOh65Eq73m+5vp8iSG+/k7DbvhQ4AuAZV0wOoJxhH/DKI+0y2LN0F
         pgVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044130; x=1798648930;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v/vZP2TRvOG9yiOtoxnlDr2TO3APwWgYrtee4o7zrII=;
        b=CViZ3MT/oc7efN5yGWuuz7MwV9zPw/GzLRBzuA8WaeRBxHwImnw7x1wCf8QYR+j7J1
         XwBBDVZ2ELUCJFKHLo2njYIYCoQO5tJNqCzF1F6cxqT+2OgzAoC8oqL8KCI3ozRp3eVT
         cq0vKPgacaP8allJI8n7gYpLRCxTklrQ7mUIg7YGRZIclmpUaPUMQlCkW8408RULRF6D
         6RDsEcLh58Bb+a/JuThbBvb1NLhQ4X8sZCPHlrbIhFGm9tG3R5YgHXdyWr32c/C4wAmC
         I1DfM0rvNfgtQd6Aelc39EUQA4zmxLRa8vtm5HbcfnVXAeZvTvsVj6BCVqD6EUZPO/89
         Konw==
X-Gm-Message-State: AB4q+uE3UxsFOzTa0eOpl49MDr8WBho3DjWyj8AkbNNAf6+nShMvf5BM
	x1qivjMUvh46u7ITM+346M89R7jdCorgXMGG9JSvpmqcAMYPkuPEu80spdS4hQ==
X-Gm-Gg: AZFdTZeHIh6Zbg6+ePIbAFGVxQMVJX+udlmESDJse5RT0OSNAxYko9IwPdNImTyuDSP
	UxPnrqPUgvF1T7rrGi4/6C+Gl7bL2s/gOc98fn9aMFGhZ4MZiTEBMFBEhbiVpwXiR3yLfBZc1Fs
	qdc97uW7ZZiCCQyHBQHo2A012KRrQrReZqueD9vVZ7fFp8Dgpr8wMWs0AAKJR0xDcuMuvm23ETY
	HVlvEzMr2gIB1LK8p7bZU67gL5MpEYtkx1187dTMGURSEZMivoPFg9yp+K05LzzlKNBWdDtB3hg
	Fp71nEx7/M1gBH+IVG7Ew8VjVJvYB6entaH4FtBRhgE7gZBvhnOXNTa6cTEze7vnNvy79GQ6yzb
	IdXxaOpKLeTHphHpUnj6Sv+5CXp+Qocdr2jgGBLGAfm9D/Av/RWZbLnEvbq0Tsmy0TWgtE3D5zq
	mvxgjoUO3gNbEqounBapSQ5oSqcdjkgtTs3bMENVUz/wkbLnTswYWkfuOiFpp4GD1Es9r9lq1n5
	W5hIb3hnfE0SFjK740ibqXIKYZN+zEEHvAaljO+RwL8tO+Hbh2Va91yI31IgxO9nvwojnVPovza
	fLyI2/Kd
X-Received: by 2002:a05:6214:3201:b0:924:9154:15fd with SMTP id 6a1803df08f44-9249fe8fd45mr110967216d6.56.1798044129692;
        Wed, 23 Dec 2026 08:42:09 -0800 (PST)
Received: from [172.17.0.2] ([48.217.155.22])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40935sm111795246d6.40.2026.12.23.08.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:42:08 -0800 (PST)
Message-ID: <6b2bf9e0.8d4db4dd.236bc4.d770@mx.google.com>
Date: Wed, 23 Dec 2026 08:42:08 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2910532811727885988=="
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
To: linux-bluetooth@vger.kernel.org, akolesnik@astralinux.ru
Subject: RE: monitor: Harden print_packet against untrusted input
In-Reply-To: <20261223094410.321251-2-akolesnik@astralinux.ru>
References: <20261223094410.321251-2-akolesnik@astralinux.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2910532811727885988==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: monitor/packet.c:603
error: monitor/packet.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============2910532811727885988==--
