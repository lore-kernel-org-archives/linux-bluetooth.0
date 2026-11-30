Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060007;
	b=jWajY+akB4NCeS4PgfSYJbhqY7vC0agTybhKHc9YEXSZ1CbxPYYHWgmTikRpXZsYhV4q
	 eXpj4UkgEKqffhS0Vn+k3iBCKO/Bgq1MB487O5I8MBTPutLHUkzUqwWg9dSnl5PREK05i
	 65yDNiktVi48FpIxbP8yOdg6O+ff4HTVQETBVw2b+zUdI1kyt4b1M/pe4yTPYeW8c46PP
	 O7o3qrpaJ1cQoHtKFSSzqm2KOoOaw6iiP4rK/vjfYmVmBc8Yx4750Lw/68VYsidiI5o7L
	 76l1xmm5ZhzQeiHt6HM1aadu+9n/YMu5NtdsgCwEBEka7wcemkXEbR11m8zwvfgIzdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=B3YCWfxGlcvAX4d5ZXt+I9cwlm88eeuEMMajLfz76o8=;
	b=ieSnZSMr66UuTfsnslismRl8GzaPQjY9qGGo/geFoBWw40QRLxqm/si7titHx9RJAdFL
	 GICEOqJAFxDVuAv3VqXW2OPJTjaEURi2eHTPx6KEBYGIAMPNjLSeJ0mFwAnhUsQLUchcw
	 feE9fYzJIY2eNhrWZMgl6z129LQvU8s89B02ZNobCd9pOlZysgKJsdI6EKGS+edykMtPR
	 Sr7G+pVqCXN+r92TWfScX/XkgU7q7XPJRuflE0oUDyfOFzkkd1FCKtVZ8IjLAumkOFIP/
	 LaPGZPe9SmzS2ANWK0kSxHNSMjQH5UMKb2PhB6AJxbyxkZwQ8P3mDVKR/E8dr2DzbhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+UWBbqO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DB7606A320
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 17:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DB7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+UWBbqO
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so12580055d50.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 09:33:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796060006; cv=none;
        d=google.com; s=arc-20260327;
        b=R0JF+AxjiOYTh6yKl3N5lZiKeKMPXODBG4yHnwq2x888fUihRUqW5zl1wx1FUSud5S
         3YfANjP5s65J878PfryKPYWaqDJNOfjQBBMkqYCV/iTTdkU6BgaNLaP7i/jHbsetaSZY
         LRRH5KzinMQaMZ9zwwqwty10MYzNAKxUJid/Xbet2f0ZiYoTb5Gt5SfV9Gg1EST5MWlU
         KaJxHGiw9e7aN+1nzynh8Jq8TfgF0PZ/eWMnpiJ7Keu0x5x6zyfRGwNWUftHFkxIsKtq
         +BqJMQNvb8SXyjiygXTEGPJ7m67yXcFmKnlX7u0kyIFIXpbLtEhATo87fNsbNs+Hxgq2
         5YfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B3YCWfxGlcvAX4d5ZXt+I9cwlm88eeuEMMajLfz76o8=;
        fh=IpmK3icinsl3xfLB2C87m0f3SpkPy1MBD0DyJ4vzDOE=;
        b=GxC1E6MzCvc0yomLMN0EWP8tXejWGxWjpVfqvW8OQLqwDHNDs/SJPPTn10ONEq0kQP
         ndOSHu9/++vMJjETqbDOGAda+c12Y/UgQ2r/E2ffXzQisJcgW94gakEgMPhx2H/L+CF0
         GV+5zQH/W0vRPaI3Gi3p4RyxD9Fg448hrTUv2oqVwpd57ib6Q3bl76JywuvRWijjmYwY
         NrLBo/abyO6oFAU8f3bcr/rp7JarpI6ouekRxC37S0qHYRG12hfCLYjjLWG9zAwA7rd7
         QPRmPBtJTCPuZofYxUhHQvkPFUg5CcUSFQePf3cujjO0TbuaxtHrbxgqfSky+GlDy2Ln
         hh/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060006; x=1796664806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3YCWfxGlcvAX4d5ZXt+I9cwlm88eeuEMMajLfz76o8=;
        b=d+UWBbqOswHKCehzjFamcwgD8EKSqb67UCmLM0gSDRe831vX4jz6yoUszyfTYH2IpS
         rq2U1VxuuWnlUYBvEGw29Rq3C1dM9tfJnwX8cpRC0iKX+TSjJUpzoPtsV8Pcf0DuAQlU
         s7FiXdMn3VJ2HAXlVbXSO56tGFFcSh+I1BVJSoc8RzXAyz1T5qs13ipAB8D27ozzR5gV
         1GgZkMXb8a4fkPLLb2tAtxgdmer7APiAQcWOR43yp8CFLYhL95UdiWLnCp6RCzkKf20h
         ti88UuEXdVcwSCfuOAsEFOnAM9tXXdt0pRnoTySJP+03DiDjSv51QpIjvvAVIqr23X0E
         OQnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060006; x=1796664806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3YCWfxGlcvAX4d5ZXt+I9cwlm88eeuEMMajLfz76o8=;
        b=vt/4vfkm7m2Mx31Fee6Q1LZqft9pGBURSPMRT1+RoMMTmY+VkQ70EhH4VgoWH5i11G
         DWuhiuFvjBgNLqzNqCOWRsdaeAa1M67/Af1j+NRJgtFhbrWk8UOyqphq4Te0RcwYcXTw
         cS0Y7CskjMZDTypjqcRRqo2qhogAWdj05yeG0436WLRy1dT4Hkc31y/NyngAixLnWAVr
         /rJJTOd3DMr5mxQ0QHa8ALjNqir6R95O1igN1+uuy4P+Rej4xMHlvMRKVPgY8UDBqRVF
         JuGnlbRDjR8H7ZWpkcTY5Ob1cSIyfI6T/9sqYsXslSCkMjYFOseUR98Gjrn6n4Q+90R+
         /pVg==
X-Gm-Message-State: APuU4Z8GDxyULPYjOCDN1aM43qyx29xms+oahokaxKlC/Difs5HswVRC
	hHo+vIxUmblCxxIBWmEwhcwG6ZLSUaJl76Ajf2TRCDyU8L6is8fiSilw1+FVNDvIATlJkW+y60N
	/ZtPg7HtIWR8gj5lWMpdIZHHJTjZRdGQ=
X-Gm-Gg: AZFdTZdX63mweMManZh0usljLcozXGJyuCIeQJbJqUaXIiIbjWAM8UeehMI85ZgT51y
	DaVTNtgzr7dA7v25MUDlWYdR6mvlixCLbbGjougI+AqBXC7AEH5B7C6RjxXL/QoSnQ4ohSzwLOo
	al640DL23HHQAKsZ1jyF6ZPZrs4i5QelaTeM08UGe1vSh56f7cCcW9ZamdHbrl9gGn7RBALiaUM
	JbuuaS7oXLHOCizo9pvSitlAitz2gUmLmMfj/5GtUF2h8rDRlz+7MnhMUb+paotkZXGxdo99qFn
	zghdfDl3/o4kbG4Xkq82vMeFZCvFGmDnfD6Ku+RprlOqjaeAeLVhdoIU0l16f/7KbCD1Ga28wCa
	P0274yJDdPj3zzWLnEwynDytSrzeRLMDA1uj7cNMJ6No8I98Mow+rUxe6HeRE1CoYyU+fbubkm3
	FWlGzUmUiOumN4Wi3CsdR+wvUUfvi4APQucymf+bjTt1PGnw33w1HjhrJn5hg=
X-Received: by 2002:a05:690e:144d:b0:67a:8c43:753 with SMTP id
 956f58d0204a3-67df44fba7emr12265349d50.97.1796060006391; Mon, 30 Nov 2026
 09:33:26 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260820174633.1570398-1-alishmery18@gmail.com>
 <6aa2fe72.eac42b64.1fb192.4ea4@mx.google.com> <CA+YCZ+oe9gDvL1VeeXu-kCe-bZu3nbFUKv9JaUiq0BWvNLe_qw@mail.gmail.com>
In-Reply-To: <CA+YCZ+oe9gDvL1VeeXu-kCe-bZu3nbFUKv9JaUiq0BWvNLe_qw@mail.gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 30 Nov 2026 12:33:14 -0500
X-Gm-Features: Aa3M54p1NsLHSk9l4GE6E_8zj4G6qrq4NVVBBaSOR6jloMxVQpL7OAXxEWNT19s
Message-ID: <CABBYNZ+k3FxfbtbenAt6Nb5m375y0+vhYbZju9YO7kKbwbxC0A@mail.gmail.com>
Subject: Re: Bluetooth: SCO: avoid deadlock in sco_conn_free()
To: Ali Firas <alishmery18@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ali,

On Sun, Nov 29, 2026 at 11:51=E2=80=AFAM Ali Firas <alishmery18@gmail.com> =
wrote:
>
> Hi Luiz, Marcel,
>
> Gentle ping on this patch submitted on August 20.
>
> The Bluetooth CI passed, but I haven't received any review feedback yet.
>
> Is this patch still under consideration, or should I rebase and retest it=
 against the recent SCO lifetime changes?
>
> Thanks,
> Ali Firas
>
> =D9=81=D9=8A =D8=A7=D9=84=D8=AE=D9=85=D9=8A=D8=B3=D8=8C =D9=A1=D9=A0 =D8=
=B3=D8=A8=D8=AA=D9=85=D8=A8=D8=B1 =D9=A2=D9=A0=D9=A2=D9=A6=D8=8C =D9=A1=D9=
=A0:=D9=A0=D9=A1 =D9=85 <bluez.test.bot@gmail.com> =D9=83=D8=AA=D8=A8:
>>
>> This is automated email and please do not reply to this email!
>>
>> Dear submitter,
>>
>> Thank you for submitting the patches to the linux bluetooth mailing list=
.
>> This is a CI test results with your patch series:
>> PW Link:https://patchwork.kernel.org/series/1149255/

Please resend, it is no longer listed in PW.

--=20
Luiz Augusto von Dentz
