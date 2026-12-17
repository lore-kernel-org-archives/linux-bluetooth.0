Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521359;
	b=T51pE1n2t/wtmg91rdG3/3GLai2ls4WBY5xDXQa5iOHZIDChZ08dxmqUzwvYku3z+S1C
	 DUDiJHIfqP5xG4LhAd8p3gDc6a+QHsXAZFJgjRkUYqoJ1TF8HlhhjZ9tBL4TTbA0vMnPO
	 PUW5wt0sAlbyL2OFWNrL+EV6v1TwJSIReQ+NCm+Vnt7qiLmfleG5+c0w/A45Qvpz890XN
	 UT1mJ84iRnmYTzwfnZmlKIDJ1V7tGwIyZiyvnu9TvgDO1vBmPcM8QIaNR8KSOZVl2upMQ
	 fmUCd8aWDPstT5bMtao4MPsYK/G/wqJmvY9MZf1SQ7u7EiPHTgYlKTvtMJbACRfotTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
	b=L/i+ujAVWu3hxyZCgw79jabiJBco83jWXIkQwe13hAZgUeA0CT1SUMGl3SsbVimsxzfZ
	 xxoSLaqW0BN8bl3iuPbOKKGmBj4JhWLGpPrdUwu52bBYeLWitkpDoX2UWOAErvWXXxx4D
	 0kV/JpS42E4tgtgM0mmCz0J1Qw8QEvA3xyVQA1dyj61z6VRk6xIK2ZoVMuOcZAJsOBH6i
	 ltWfqGrwAsB1DjSzOA4uAM0XwwpKfLfMlc5wisAqmLJKEoVOQSQdNlEcboqKvW7Ec0BCk
	 QJOqzijMCWhX6qTIAL39iWoa9hUpI88/iY36v8gXtbuzIXRDUZcYwNI2h0XZ3NaK9Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTgt8veZ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94777606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 15:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94777606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTgt8veZ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1a4443407so4715705ad.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 07:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521359; x=1798126159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
        b=OTgt8veZGKLk3Thw3yEEkqs7e5G5m1iTrOSkJuy+nULejbfOVcwqNHIIS6YoE71o0c
         5eGw4lg5rnd6gfTHf5cg1rUlhAch2dVH3p0cOAyOSZCJ88Q/lXN3JM6tVqAHLxf2MRUs
         MxogNYfO4i9ThFe83BYFkUJUmDvbVlLHlPZNhvwRwvhgdOPFNCQ1O6MTE76tW1a24jNn
         3TuNvASsqhr/Y/lZQkDTyBWAXuxYszjjzVM4N/lEeI3XMZQ4ATsq2V+IdqR7G68i+5QL
         o9WMVQZ6g6VrjzvFiblgSPVlpi3OB9NgcupR/TbrZTw248VIpklWlQKAG0EvZDgIOwSJ
         ++Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521359; x=1798126159;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
        b=VO11ROnTkzzKJt65v39hVSfnNssr9kZ/Iz3ZoFsy4cY4oCDemxCieJYr9H8e3EcwxX
         EkAd3ckG7X0UmPzTEepVn2QiXq0e6aOPuZN8gJrpqXKxkYhktDqYEFwzPe7Aq5VJxcPP
         Nc1Q6fuJewViV7fsXbc41SV5rSzsyHXAu8ATqfXdlAOIl1Jtogyi5gEi+TawjvOCYUn6
         oPFM1HO/IdULg72tpvPRlWZhHlnwpqKayXj9GxDk7pAm1XFB6g6c9wM927v75IsN0BHX
         V9Jg4ZZ5X8b3f1YtZCEdIg/osXzONE6p6KQKw+4q5iQy85M/uJPrjLyxi6miuldGzbzg
         6cnA==
X-Gm-Message-State: AB4q+uE7E3oXEkDnlV3TCOnaRDo1ihh61rcYfA+/npUkoLP1RQQof/ec
	eyGlykmtAInyKmL+OOo7gPSF3aZPBxRIPT8byqEHL3na9eMkDFrTl5wr
X-Gm-Gg: AZFdTZe3eVlpvSCiK6fTI6pZXNLHx7XiFcu3J/nY9YzofFi7J8nHIMDjG/EYd3+opK0
	/LH0FYlafKYcMxt4rRIfjPCGa/gj92wiYVRht4fPlUPRscSOinEK64UOksZ4ATs7vXGuMhtTzGE
	SzZ1KzTWRc5ioD28jzr/eeWlT/OMPZVTGYz3STnkibW4UPHV+KI0WHlNl15WdeMc742lygyyj1f
	MqsSUSJiefRo9yndtSspe9Tv/3LbiXAo0EnIWHtJxpb3/0JkzHajrCUMc2TeOsBxwLUqpE1WFJ2
	qHeKjlWqB8F2R8y3nQC0fUHzxVJQMvvBYp0TyXqJoMWtTUnnaHUEX05Cdm2yAhmeIYkvV02xkj8
	NgPiZvkUJiWShRKPuX1nIO5j/vB99t1AJWJVsn+ha8C8BDqf/i69A7eIXreKWYlmJL6NkUZat+w
	omBBctWz3QiJpBXpX7uTgoNAoRX4yI1eVczs4wuUgI4OGIM6Nrmd8hbsrSwNOdGv1PRX3jN4fXu
	QgsmNr5QRHaxHr3pG1yDRL+Xk5wCrf8kS61GUIOcCGUyV60Un+8WpG8Qt0yhX7ppdxXW4o4Spg9
	IfwSPoY/Xok6d0ddki2X8zesbKz2P1vfXcsXr182LkA4gamRxaD/TWKLB1XAT0ca+8qpLar5gVe
	91ujulNPnNLWIZ31u/i7WAwSGs0j1CMg=
X-Received: by 2002:a17:903:1b30:b0:2f5:1af0:36f5 with SMTP id d9443c01a7336-2f548b6c364mr22726315ad.15.1797521358785;
        Thu, 17 Dec 2026 07:29:18 -0800 (PST)
Received: from reply.eml (n058152022226.netvigator.com. [58.152.22.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a6e197sm76126875ad.37.2026.12.17.07.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:29:18 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev-bot+sinfo@kernel.org,
    netdev@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org,
    Alexander Aring <alex.aring@gmail.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    Miquel Raynal <miquel.raynal@bootlin.com>,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Thu, 17 Dec 2026 23:29:08 +0800
Message-ID: <20261217232908.90905-rreply-sinfo-xuyuqiabc@gmail.com>
In-Reply-To: <179752080260.3303.17436201498636568042@kernel.org>
References: <cover.1797519720.git.xuyuqiabc@gmail.com> <179752080260.3303.17436201498636568042@kernel.org>
Subject: Re: [PATCH net 0/1] 6lowpan: validate the headers used by IPHC
 compression
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The issue was found during LLM-assisted static analysis of the 6LoWPAN
IPHC/NHC compression paths (no production crash or syzbot report).  It
was then checked with manual code inspection and confirmed with the
40-byte IPv6/UDP and 80-byte SOCK_RAW frames in the x86 QEMU
mac802154_hwsim setup described in the cover letter.  A Sashiko review
of a related 6lowpan patch also flagged the same unchecked header paths
as a pre-existing issue.

No repost is needed.

Thanks,
Yuqi Xu
