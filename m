Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882901;
	b=w8iCJcD01081eya8t5BLs7t95IiyAwjlxjzrdkRbLTQT9ZhNMg5atIqpo8ZpRpVNTWf/
	 pbYZZ+YlrHTWLTZzuvUzGBKUX+JMvbf59Vmmy0DFnA6GvOHzZzIWI6wgcQOMuF0kVdJE7
	 gNokOLay/CYageXi/s+E/HYwrweS09PgVkULF/mXF8yjAY5frZGofETk3RiCp0fM0N4Mh
	 k5k4SnlFsl9devD09c3QDFcp9rKlaitBOCFvFqN6wC8mObdjTUSa8L9aoDtoaYAzUpb/d
	 hzKc07COHCTDSO6LPZ/r7Yu5ykePC+FC7zWfeknXjFxOo0bRf7qlE6/URPjBOT3CtWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jp7eaGVZiN+OlmQ4mFBheWleRh83YB8MNGwNJDjU7fo=;
	b=TS826ljIx++iiKbZ7QM0QQYArLzJCdCJ8hUW7bhMjh6AtAWLqMRRzvdlNQPXDfMd6q2a
	 CvzHXJYj0J2AngE7baFI2VWwWeO6OT9p/dXTX9gbU5B5oBkvYn8bQaQNnvSD5bVnE/qdc
	 h2jM6z0kyspf+vOHfkh6HpzOUAWl4NvX+92P74Qojg6DlzNS0ZusHIcefKIQZsu2Aub2e
	 XtZR2bgTXPUWah8zcWy5o3EtCEbpk7z62NLHuI+StEtVek9W+IP25vmx5fhNNDmYpiMsW
	 3InCMoA2S19QGeRA7XUEtaMrn6pT0XLSd1JX6c6hZ6VknnmdP/We69VkhibIWqUVQrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Pndx4Ppo;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC26606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 19:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Pndx4Ppo
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598f0c533fso23611666b.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 11:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797882899; x=1798487699; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jp7eaGVZiN+OlmQ4mFBheWleRh83YB8MNGwNJDjU7fo=;
        b=Pndx4PpoW7VnOTLAMPQKuJSJ2CcMePV/N7K1W/mPLfSz6OuUv1FCITnwPFi0qXWacL
         kfIInxUmA1wsl/iyeJpvfgD01KMe5wm0jA6Kh1h+fOFptcpuNsEyPj6RMnQytS1qdsHz
         N0caIQASzXxOJngxfOM2vnDjky2GJ+pCYG7N8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882899; x=1798487699;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jp7eaGVZiN+OlmQ4mFBheWleRh83YB8MNGwNJDjU7fo=;
        b=F4E3stghYCh29bRxrAX8v8VaMlgp110rgK2grdH3Pk2dS7avsMZRFmOb4IpZcTldH2
         /gbrt/60TWZoacPyxmRU4ugvBXd400UWiRrJVbeuD0MRxPquVyAfyyVn9clTDlcbxNDP
         ycJ2j+bwoEVA8DT1DvmvlfR0r+zyAq5Ky56Eg9YoNEsHh612kt0O5lD27OJpOyRScNHN
         iRB1g7CZUWGZ5yg/8kbWw6ebRsbsFVrYusmyQfc/2aPjXWbSdSgjEUZMNWWQ8RpkUr5m
         brdMcm7OmZKBKyRgKGXwsiH9EM1DfVzoE6CE89Ao7pGD1Q+/7rO4JOGvcqgcANa4PmJ2
         nQJg==
X-Forwarded-Encrypted: i=1; AL+hErGVaI+eoEeYt0YZB+wOAAZBhWRGTE+oOy5H0KW6vsRHsUI475gUbwbBCCLg6qnIDnNDFMtESKjOxBxmTQ9iUvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFglesWwtFi56yFqCv66RxgtcBN0XNdCT8Eib/EeDin+1RhZimo
	f/E5ubmLZ9vRgEdryau+Gb8jxvaejrReT8mb4uNSQdYXPEfWags9CSQGA71i6C75zwIMgTnSWGO
	X74p0q9c=
X-Gm-Gg: AZFdTZfl172Z7VSFBJz7s8XHUWS92J6OBvNorx7mdSjsR+beT7C7M4io/5eFwb4FS1B
	iP6XToWl4FHHCzFpZ0kBKXLroK1vIYaUeQE24sH+2TQ8OXrTrqQiL/mobDM8OaD8Y+OFDePA+mH
	qWUwjIl0kMlb3x0Rxo1pKl1aJshFnKVQFsAsD13L9Vct2nXVjYo5ozoay+yCBbv9NWi06cgl6bQ
	EsnRE7eVVL94oDHVg8dqktzZPQr/9VuXxqouCur1q5zUVQm4KuftabdUdGAegZFucDzuE4lc85T
	nXqPGKE9VKsXSvIoZRj8F3IQHvOGM6vFGWnF7HqX1b8Ebdi4ZAlRnutNI+JDwPrvzew6TJdgwnr
	5mSq/QVBzcH4d9hoApTBUkDibqBnp76/Hddg3rW9bSJ5MscZjTNQfUk4KEttzfLK3FC2ByXC/hk
	T0OdlGCA306H15TgJxG3iTs7XTkHATBoT8ETD3RPGbotyQzDi4Jo2HbSZvD11DYswLpIJhSTyfK
	WkfbN7CNbKLVz+njYdkbp2gV/GAcBLVySOSw2oHQ3hrCb2ToPDXY0BnHG2kRkpq2l3VySMWLsZB
	aGNOPqRipXdYkVohV7ZR7F8ja8HRRpBSVJ3Yo+oi5zzKHkQ6aJA6r11IHlob4aKqZi4hD+UFB2R
	B7SKjrMuUrDeNZWuJ1V5iq0ek
X-Received: by 2002:a17:906:c102:b0:c59:a6fe:73f8 with SMTP id a640c23a62f3a-c59a6fe7544mr394741166b.19.1797882898772;
        Mon, 21 Dec 2026 11:54:58 -0800 (PST)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com. [209.85.208.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm190826766b.52.2026.12.21.11.54.57
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:54:58 -0800 (PST)
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso19387a12.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 11:54:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE+Rwq6WSSVGc9UClRBukUrpxNUCTH6PdrjbaAuOJx2oAXabDFQ194Tv8AE7yRCBypND5kBuHPEycLW28hoGjE=@vger.kernel.org
X-Received: by 2002:a05:6402:c952:10b0:6d2:1dbf:49eb with SMTP id
 4fb4d7f45d1cf-6d21dbf4e31mr883890a12.23.1797882897745; Mon, 21 Dec 2026
 11:54:57 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220222308.3384451-1-kuba@kernel.org> <20261221185453.GA3464525@ax162>
 <20261221114912.0eb5b8db@kernel.org>
In-Reply-To: <20261221114912.0eb5b8db@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 21 Dec 2026 11:54:41 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
X-Gm-Features: Aa3M54pnZcX6VusSDq98xp97KgwNclq_pfHCp4vbJW_D-lVW1FOOZzyvJJPhkQQ
Message-ID: <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
Subject: Re: [GIT PULL] Networking for v7.5
To: Jakub Kicinski <kuba@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, pabeni@redhat.com, willemb@google.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, rosenp@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 11:49, Jakub Kicinski <kuba@kernel.org> wrote:
>
> Linus, if you care would you be willing to take the "fix" directly?
> Or feel free to slop code your own fix (pretty sure the posted
> patch is pure slop given the author).

I'll take the fix once I get to the networking pull. I'm working
mainly on the -tip branches and some core kernel stuff today, I think.

              Linus
