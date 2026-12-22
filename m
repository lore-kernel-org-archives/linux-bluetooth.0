Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959735;
	b=0lfOLBhy7IyWRT3/2z9aBIJQDjS6mtKsL5VnWG4+Jknab8BgVAtGB0uJ4PhkBEf7DW6G
	 AEVHU3kfjZvtQwLKDNOrxKM6CezNNKpUdsrUkDT6Pb2A5QMlepS1Y1ipjd9Evsqqfq1ob
	 OKVukdVutx0YEF2tRH9RnRiFMrkJBzT4xJBZmN4VYwDcmS56/gPYN6+JbC+Ax3wimOCP/
	 jYq1uDX+/cmaQk9QEEP4Cz+aaDbZGnLbzLtA6mIqN/fciMEIENPB3J4BN5X0oJdPvi8Me
	 50Z7DQ09jGt9oER6gVWA/spcHqwIxLEpw3DF7ae0a3ieAnyjUbwCahsurytbfDKk3dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=V31T2fpsq4Pwlot5ZGDchTR3Na8UNheb5L2MdvmKgog=;
	b=olF1of7V+VCHU7mTr/BD4U0FTSsegVw6s/XEyUf/VzUGCN7i0kHG7XwLzLuoHN3S9z6d
	 SjUj/YCkNP9f+KpDi1+ifVEvQOn3AQrpaXVK0WxbQtSfDgEHW/huG+t3sN+9AgN4kQ4SG
	 Ks/JfPc7i65F7OpSuqFTL/fXhmHsK4lQir9q2na0DPcgFWEUAl29RFJNVY5m8S496X1ky
	 KA195DMNXKhCyiHSk9UbMvxd2r/EqiPFzNMlIWKJjtGXebdjQMr2kJsAWEBLrEe3Bpme5
	 Sn1e2YRrPpZqamdXcRWmguDwNmCCX1bmHoWls1SFFbzMw7w8CZAOBSu6M0+4gsfw81Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=CdbooJZ6;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F2C606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 17:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=CdbooJZ6
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c59f8a10782so23553366b.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 09:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797959732; x=1798564532; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V31T2fpsq4Pwlot5ZGDchTR3Na8UNheb5L2MdvmKgog=;
        b=CdbooJZ6hZv6A7AN8IKHrnWbaKA68ykW5V4BR1S4lTEN9pg05s/BO66yRuMS4LKvFu
         o3cB7JR/W4uqYn4bAgyuTb10KV/UzqdQdI4sZWyU1fwhJderoCv3kFHV3gDuHxKEczZ3
         4XI5Cx3jo69PfhkcdhXHbXIoyvdYLkc8pVLkA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959732; x=1798564532;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V31T2fpsq4Pwlot5ZGDchTR3Na8UNheb5L2MdvmKgog=;
        b=pmdfBmOi0VrL5XqlmZf+WbPXshUUxfTL6Ll+A93YJ7a61daOD6LZYhlvlz1hgoVemZ
         Ma9+42f2TmF2u0EV6103oxRSjaW0j4dCD+JyHjyby6w7phpb9Cz0+QsMacgTKF2NY83Y
         mHBTRmaxnsTNzu7p9byTpVij85WuAeDAcNZXYGrp28kmtLAH1byvfI8f907JNZfSNSS/
         dy3YR4L2F6t6jQupetohpXseTS/5SVInHrgBYfiWQqmb+et43fLbjFEhfh2YcDSlCFxy
         LBRwYLo4aghTq5mPuv2TJBD3zjYZPL4E+Pp5VvmlitEb0h/MltkilXYA0JDWkvSjh4Cp
         IJvA==
X-Forwarded-Encrypted: i=1; AL+hErEkbM7KyUaAqMHUZMAweufhyUuhw2ZYK/rv2XnL4ZxGJh8ZppLOkKb0MoD+bdAW4HRYgC+X7vHOjoXetZpVkK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoJx45/OPrr2RTM/I3MYERx+1lXVU79BUsluNU6foMSkas/Cho
	4VOM8Cez9UpW9PbzVYbtpzPA0hh+iny8IsOblfW3PakyAKLVSnGGnOpdCUNh/J0JTSP6huRpF/D
	l0r1zCBo=
X-Gm-Gg: AZFdTZd7QLvvppO+UmkleL2RAPScJxyDxCp1YNmzZ0++LcLZIAEyNmuAqQqhpPus3h+
	DRx830ynC2lQ54RRLvr/aVJzNb/l+hVRv+Cxfjvw85dwnBMuHPtr4OMGcPwgxkWHMfEpm+zmXWc
	gmQJqyVxgpJpsrykrGBFTlFVsHcmp5Pz4nMmw7gsnrVEP41UqeGXiZELJISk9IYHe4K23xY9m42
	OcZKxlZZ++eR62Va5rY5XvgZU1mpQko4g0OS2u1SAMjx5D26F7OqD66KwgqkL4q5py5KbVw7psC
	MTz31PVbk+klIXFB1VF4T9AvTk/f2ifH7SFZo0+5+1oAxGKivPGwEzw/4hUrp+ABe8Hlqw4G/Dj
	h6sHXKz4IPvbWvQ5ZO3ngGa+I1JcY3bWITb94Zh9N7mwvgILNGtDc1l6uBD3V11WGXDcg/I8FbG
	gNpNBzFSK7neqOfsaEGNtMkQ7QSGsohPNrheMnLRLd2CGSL/0s4ofT8I9LRotcah1YrzCV3wlvt
	ZKRYmV2YfSnMth6idr9UzGSnb92udCBPHaDMb7DDScsfDbQPjz2oSG1ovthL5K/qLTv89RG03iq
	SchIJZoAXOotH64noBBBCPf8KkNcxWzIPiPFh6Sjw0zMTCRCgw2xmks2TFKabDARleYkdOaLoai
	inL7Fsxm6sdJpO6Sw5I9DoQS3hJ8J6jvIkSt86wcIYKdueA==
X-Received: by 2002:a17:907:928b:b0:c56:2fb7:7d50 with SMTP id a640c23a62f3a-c59ea82731amr194263166b.45.1797959732448;
        Tue, 22 Dec 2026 09:15:32 -0800 (PST)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com. [209.85.208.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca64dsm257232666b.15.2026.12.22.09.15.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:15:31 -0800 (PST)
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1228072a12.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 09:15:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGTKYA0k/quyTRQKbu30LAEjvLRPEKl+mNQjYez17caYcfCKG4SINl/Hh8Db8/7A1ApCaATHMMSRXlrg+Q+t9Q=@vger.kernel.org
X-Received: by 2002:a05:6402:2750:b0:6bb:2a86:1a37 with SMTP id
 4fb4d7f45d1cf-6d2ff8cc233mr1901319a12.31.1797959731604; Tue, 22 Dec 2026
 09:15:31 -0800 (PST)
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
 <20261221114912.0eb5b8db@kernel.org> <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
In-Reply-To: <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 09:15:14 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjSq7kaj_sCywbG-kSJYEnrgG+++aHsWOtNaMOOT_zvvA@mail.gmail.com>
X-Gm-Features: Aa3M54ogJDBz0R-kHbsPlHpE9L4E_uEFbEJCLcBU1lPZzjdnVGvzuUnUuLZOVn4
Message-ID: <CAHk-=wjSq7kaj_sCywbG-kSJYEnrgG+++aHsWOtNaMOOT_zvvA@mail.gmail.com>
Subject: Re: [GIT PULL] Networking for v7.5
To: Jakub Kicinski <kuba@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, pabeni@redhat.com, willemb@google.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, rosenp@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 11:54, Linus Torvalds
<torvalds@linux-foundation.org> wrote:
>
> On Mon, 21 Dec 2026 at 11:49, Jakub Kicinski <kuba@kernel.org> wrote:
> >
> > Linus, if you care would you be willing to take the "fix" directly?
> > Or feel free to slop code your own fix (pretty sure the posted
> > patch is pure slop given the author).
>
> I'll take the fix once I get to the networking pull.

Ok, I did something different and - I think - simpler.

But it might be garbage. So please check out my merge and call me
names if it's broken.

                    Linus
