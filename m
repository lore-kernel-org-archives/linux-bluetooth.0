Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541506;
	b=Gl6cKFN0oCa0jZbdRMZcRYXp1LFpuIqTuojN7wPh91jHp2VXpYCbh0g0k02lUaQm4KAf
	 p/pBlK75iPudeFsDAFh+lzsRqS+sGWrqt3VZe2vDMdPmsyI7GoK+r3UO7hlJa/Gkl8pcJ
	 HsFR5LQUNQUj+r0WLTqu98SkzqE/fK0sPjAZ8Kujk2p2883/UuPtdZapR21NjpzX+P6jl
	 VDE3dmFEq4Fg62MapBLPBhuS2U4YB6G2ZhbUmxwGUxKld87deSHpKQvNxpKQb8owmEfy3
	 WawcrjLh8/bphVMepTDcmBcFPERnzsome4QLa0+B62SxqydMTP5JKbTCNPInhegxQpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YdAouwfDc0FZPhjqZZ8q70x2m+4AblIxg6PupLR3uH4=;
	b=e5N9d0yTagn8KCvqjyhySfAov5tHQwQiyskNDpMxKS6G/YQ4TLvNAakF+YCA9EnzyAsv
	 0MJTLtJIDo/DMlPxtk1FvOFqoFwownbavsLYKZWztdoxq1wCu/3gnx+J1qq1g6zhoziwM
	 cCyL++or4hIrMc2BNYAf2/8ry0t+ZhmlsosjyvWyNUrzeqNCbC8gfFq1ZOiVxFMVlgYmT
	 1cZ9GVmGt4I5Z2F/U3GJuRFr82A6S2dEG6xh4PB8w0ft0qi1ojxnBRMGmFG1N+c1osgd1
	 fPeJe2MaN0YqKku4625Ykf4TUEen7RVnKfohFtz54NLe63JcUUzx2/4V6EvW8KWaJhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gulpkFFI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810BD606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 21:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810BD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gulpkFFI
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da69e7c31so1266737d50.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 13:05:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541505; cv=none;
        d=google.com; s=arc-20260327;
        b=f7ZOBjBMsdNVc27oCjVz2ddFP/sxlKwoR6PI7Do/L9pL9qVjZYQMV22WKueBb60fOX
         p6qkXKa9k/cA7qYpUh3NP30uzJJSB5VLJAYBysLbmyNQ1rerG2JLBEYsuQnC8XuS15Vu
         q07z23phxqbMkJzGo1MfQAZ8rNNQa8KZOAomx2VNo7wFgW/CjEM3y+DWKz1ZcDFS2O40
         l3no5rFO5dVm1btOhjUROUuYQVb7n87ZyWNdrdynSPcn5RGXiUI2U4Ts+viKHJWfXTvg
         cXvkqTU1SIrhe3RzgXnLO2tnJ3iN98CeClXQyp345BFFLCf7BejghTU7IVm8j4ptzQyV
         0aYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YdAouwfDc0FZPhjqZZ8q70x2m+4AblIxg6PupLR3uH4=;
        fh=IgTCt+NBTgKlu0vdfQsF0vFK76p80rYjoOPEzXP9o1U=;
        b=LgzeoCQp5f/VZ2NsmB+/RVoY37+Y+QEJODTLrNCywG6IylkjGPNz8qt6S4e7u9hAfm
         sxkqveNy9EGlhQSmwez8wqZ2W8cxdhNTlppjTnN67gm2C3lhey1mJ/f77c03OUQloPsx
         yz7cnHvJeK44HFN6AYgPx1YYEbtESsvE5ZWD1k7YTd/3/8OHw99Zv1UFV3yAzBep+H6g
         MibtldaKwDzps+syKzRpC3P+FxdlhcHUNFJ9lIhyAF2HFuZN5qFU51As8wut65+WZEO5
         xDHQT+VR2eu9znAR3itaLbLRWOu/qG/I2sBg0jcUiIgLSp2lhS2yBHNBlvNGrCvNgxfh
         WtgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541505; x=1798146305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YdAouwfDc0FZPhjqZZ8q70x2m+4AblIxg6PupLR3uH4=;
        b=gulpkFFIq3WkjDDUFb9SYyOB+szBfl04Q0wHgJJ7x+RQS+jzfdcWhdMklduJoh4qO6
         0tbL9jZ4JTVvS5xAyiXER1VAUEzXBk5uaVRBGLm151WbXXGGslfIvG4yW/l9pqeSiSLw
         ZNBCTKLEjtgjX0qWaaty3zeDxXuyn3vA7DFs+q3TVU2ZZWj7rZPmJeERqBhG2+qE8St7
         UjbN4stbkZR2GTeB19obOZQNrOsi6rTxJk5G/1P+h3MGsbYXqVvocdtVCCI6EE22fCAn
         SUnUqBUaOzcedjv8jFVHSTb/FRWt772wTZ2oSXyETZaFMxruTnF6P6sXaEi/KOjDnhcd
         /suQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541505; x=1798146305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YdAouwfDc0FZPhjqZZ8q70x2m+4AblIxg6PupLR3uH4=;
        b=DjJwifmUQs56gGqd6Ur9XkeNqDHbf1M87KwqWS8iJsIzOSQzUKbKb7NRDx+s5T9YQd
         ws3c4UjI5fuSN7Ipqnz3G0Tw4ke9VzBLJ3wlgzoVE4PHq7E9IT+25yRkdiynUxQoZ9Vn
         swVbOLTYtLc/LsV8hjPUmBgYpTKJ83mva+iD8jmtKca0qS3n5iLC1dDPCoqbRebTVGUT
         M4UbpM9aE5bNhFs9an8k+h+FFWDeqceXAvXrwHYoBxpXzXBP3GUrHyn+xWS6N/2Bk6qr
         uju27uHsnddqVrN1xW1+Az277K4aVcwh9ShMabTAZQL9GjF9pDYzrxAsseuyQfUxQqFe
         d6/w==
X-Gm-Message-State: AB4q+uF46CNAN7VpBo8mBj9a9F+Nr12K+35lPfj0W4ZIhFQG650Prc3R
	idvXnspsONtKjkJ8ZlaS/O6emM+pzCXYImH5uxNFiKhC7zmVa9L2GWtPUti4UrR0KhRXvyjpBKa
	qQ4q6Hu5TexoKvXfU2rCmdwF1gE6BpwsZ66AVzTE=
X-Gm-Gg: AZFdTZfIFpAVC9oRMX1Kw1two4GmCY3l/RTsg0LX3RoZCNyF0RHef3PklQ04/06Z9Hw
	pZ30u9ctr8NxI4UzTddL0zoh6p6S2/hFKnLfHb4GoTG05Q9x/sluZ6ZgwDgOGV7p7hgnHUyO9ST
	YxNAEdq94Z/WmCUxiueUsn3qSXFu+6Avdhyg4TJ0ol2uPPUpf0oAc1Pk0Mv9FQlaiIXbK+Z7Glh
	GstlxapkOE0+vplg1vadsf56fG6F3CvJjIUzkbeXUGyqlc+z4heSiGkrTiNZiEZP2jaOkHnZxm3
	udxDh4TqDe5AOlomAPOlBWYLyhOkU9BYbUatEdUJ+bFIt2LeMdH7UYxTl0kbb+c5wtERo0td1x/
	7BKPjxU6tjkTCZPkSj/SKbuVYTPva0zwDFqNrCA5LluwcuitB7CM6Jx4lL0tF2PI11foxj2ae2V
	6SWubwqlj0aGaUSzy3FIM0Bl/fsdFOl1/B59KBy0hleI/CfMwtTSmu8RIysMp4bew6Vu3SsYEnQ
	Tjbz/QP
X-Received: by 2002:a05:690e:441c:b0:680:b37f:e751 with SMTP id
 956f58d0204a3-680bd49e1afmr993831d50.40.1797541505483; Thu, 17 Dec 2026
 13:05:05 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216133824.4013567-2-asbjorn@hanafjedle.net> <6b22e2f3.98a28ad6.41294.585f@mx.google.com>
In-Reply-To: <6b22e2f3.98a28ad6.41294.585f@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 16:04:54 -0500
X-Gm-Features: Aa3M54pzhqrGmYAP8fiDvmRdr3FMV_b3IAh1NWBSljM8cxaorhfFFJK-cDrFdJ8
Message-ID: <CABBYNZLsZuUNJ=y4tNR98SYcFg67WowWUDADUgZYC1+G4TkWAQ@mail.gmail.com>
Subject: Re: avrcp: Target fixes seen with a car
To: linux-bluetooth@vger.kernel.org
Cc: asbjorn@hanafjedle.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Asbjorn,

On Wed, Dec 16, 2026 at 2:14=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1245466/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      0.73 seconds
> GitLint                       PASS      0.50 seconds
> BuildEll                      PASS      15.93 seconds
> BluezMake                     PASS      230.96 seconds
> MakeCheck                     PASS      2.70 seconds
> MakeDistcheck                 PASS      117.59 seconds
> CheckValgrind                 PASS      121.66 seconds
> CheckSmatch                   PASS      235.31 seconds
> bluezmakeextell               PASS      76.33 seconds
> TestFunctional                PASS      1374.81 seconds
> IncrementalBuild              PASS      237.47 seconds
> ScanBuild                     PASS      896.65 seconds
>
>
>
> https://github.com/bluez/bluez/pull/3058

Copilot flagged 2 problems:

https://github.com/bluez/bluez/pull/3058#pullrequestreview-6395424251

--=20
Luiz Augusto von Dentz
