Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798382661;
	b=5ZQ+3GO1Ke9oaIjJh9abTxkD+vPr6pO5WzcGjaCCClHeHpuc+/nFOx59SWo8r9Jm2ewv
	 ta7AdwmIeXR0xMs97Wf1O9lzAgjf+gQbATkYevbzH7UEZvJ75pW35tImFGWs5DRnIebPn
	 8qhVu9O/ZiZfsmanXDwpTN3c4Re9G1jxyo0O/u3txJ3nizpBYXuVexeG9XRVNuVd7WgQX
	 oN3ZHxhW4hxzWreohbrHsHtPA8g8V06kbC55nF5LWLLDy9ysWfW/dY6zSeQC0B5dyQdiz
	 Gj0MHvPAZTJiUXoJhHFuuqqVe3C8X0FaIwUPxBlXFeCo1x8pfQ4N7dstb3AKB47OzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8QIHyVCaizabwinkvxQ9NDnAmvAjAWgNUpgzUizphTM=;
	b=sK0b5temUAjuUpnNA9lsjW8bZNRcbNnFNY6+p9Tg20xcY11q0f52sUoiJVnrrobiNuuw
	 E3fD17tTsI2te2L//k1QSrpPspIo5Yn0RBBQ4BKynsK2Eba4biogXcXMbTymwCARQ07Bc
	 KtqsyOm+4RrzTL9nLfC0bJdx6w1DpaodddggjwMHS3g+WSP+f8fmpIKxtir1BRpdyAfuz
	 sbatJZWRTZ6fuPxRSckOMSSbJT4GzKuuC3vxpyu2rSru6JmKiTEGWV0OUctAI0/H9mhrq
	 8cuPqVhWmT2MJb9b+4EfXhfI9fByQc6iXOG/9fCrKukiz78m6Luljbi0GyRYY6B5s1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgRmwC+9;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E89606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 14:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgRmwC+9
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so2442839a12.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 06:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798382660; x=1798987460; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8QIHyVCaizabwinkvxQ9NDnAmvAjAWgNUpgzUizphTM=;
        b=rgRmwC+9UNOG+B5Tv/BxL2SC7/ZMI1XyTaV1S88/gRzY+wtGMILHSWxqNW4oDZrDSv
         i0/cU3vZRHP0BFSNGpb8EV2P5Y9aQD7w1eCigaRO1EpB0bDb4zy00Zhn1wjQkcNd8kIH
         VIvmpjEyuy0/wUG/oKcvCeKJMwAhwBvni3ApB1Eb0w0CGaEDKj1Y1B9skwdR3Gcf4ytS
         PhMYvwmjV+Q86f7tXeLqFDnrBOJ6xjL7JTEArBu+aG8aXQZD7Kr7Og6DzElsbDzJaPV0
         GpDv7maYcjoaZqt4bbQOuPr9LowamZPGS3tRFIIOXEd+Pa/nry5qjRC5koZzZ/BpwGN6
         Scxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798382660; x=1798987460;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8QIHyVCaizabwinkvxQ9NDnAmvAjAWgNUpgzUizphTM=;
        b=13DAfJtsRlhrNTU2nEVbjjP3tJIxMByOYITlIaH6e1H6k20JNrV/3mj6XjJAsQXwNF
         hT2aZrA9YqfvWQKKWS3VNrmvCNWK2Dhi70ls7RYJTp2jVXV8kZ6pkb9inqB7GkQqnkYV
         Elmf+8OHp9Zx1tBspccHPZWtPSZvLy2WxV4oeeNLEcDbJzcOhty9lMJxzemjuR/nDHRI
         v2LDnXlYe47yhS0/J6Mb6UWpASTWZBjAN1gZkhB0ZRFBn12Nhy7L+BrRHvJ5dK/FEj55
         zByx0GIwBTd7F6pQj0EmwfARh+VbU13dbeHFOR+8T2ic1zPxdCxMe8wesvj0v2gqHVic
         Pdpw==
X-Gm-Message-State: AB4q+uEdSjBvkpP06eb2ur9qMSy6JUHeBFkeaQ6zv2CV3B4MA267N8em
	emP9SvJ56z6ZWdbchFm+f0uoK+Ejc3OYNtl9404og/oL95H9tgJ2Z8XyACtzZQ==
X-Gm-Gg: AZFdTZcsbLIXvDH9PsYZqtcLasnr3TNFoqL94cp990EuVBf/CIjKAr47kdRcLF3U93b
	ODZc/EqygCqcA9MJfee2ps6eLEz+YO1L7PtYSKixVyLAKMb+2JeolI+ip08AObQ1FNiD5VjAFKy
	FHDmZtrHMXHSspJ/dkRLXfOzOmipdgXgSvYxOFH3c6meUp3fu+EJkOHqzBGrdTXXXV3njLSXP5Z
	kn/RRcfoFe+m8XWW5na/RXzsQHa3MdMJYf8jvbcnvw41Fua3h2z81VFI+Z6Kns6Qo5kbqo58W/D
	D4y3nst2DT+kzUHinYjAXy6Rud0/C0ALV9l4mTWsyWoEubWIyvil/nnq2dRZva8r6M6gG/basIP
	wXIpg+wLnPQZ0WUPFPMWFhuhWl6CVIBOEdy7UvYJt6JjgLpXm1Rq1U2Fbr2Ol4Npt7JThiSigZz
	fzUKTFLULC4SbTz+nmyS0+zcYRSOKKXL7z7clofKPVoC0EkQz4jPicbmmh8uYRAo/0eRgan+SIz
	lchAfLj3bKJgKg3Ifo9dv0b9b1x6+qF+ecHibTN/ZPNTw6yO9vYEGz01e+xUcxJb+OqhrP+ca55
	ayySxEHVh8ZNiXxDz9IvXlZfaKbScLbE9V2307ws0hHfGxtdC2+yHRLHvx05ww==
X-Received: by 2002:a05:6a21:3b8d:b0:3fa:5900:6e46 with SMTP id adf61e73a8af0-430dd41a98dmr15869584637.42.1798382659879;
        Sun, 27 Dec 2026 06:44:19 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-110.us-west-2.compute.amazonaws.com. [3.42.157.110])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce44d36f221sm9862822a12.15.2026.12.27.06.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:44:19 -0800 (PST)
Message-ID: <6b312443.29f0364d.3961fb.468e@mx.google.com>
Date: Sun, 27 Dec 2026 06:44:19 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7614608808324066071=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: Prepare ASHA connection parameters before audio
In-Reply-To: <1c96a8105f895e7282a4002ce470b04dae4fc330.1797037665.git.cochcoder@proton.me>
References: <1c96a8105f895e7282a4002ce470b04dae4fc330.1797037665.git.cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7614608808324066071==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       Prepare ASHA connection parameters before audio
   Pull Request: https://github.com/bluez/bluez/pull/3036
   Created:      2026-12-12 08:24:25+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============7614608808324066071==--
