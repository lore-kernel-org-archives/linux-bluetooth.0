Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.185.170.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796323972;
	b=VazLJB5s8U9/qv7g4IywHxW4FlzbTPw9G7bBkKS8mtiIZVm+7RKPvTglcxYDEWBnm1z3
	 kKv8JJe1cN6gcQRlFqF+C8zUXoKEkGrBM6f+d8U9iKagWwrtPikOjZNoqjm4R5RMaM8E+
	 TgC6HsoLQis+HJqIZhwTZftI2d3JOwc50phsbNUQBrVftiLGuv2RLORRk20drp0PD5Gq7
	 x1S/y+4UCExgvAFXYnPSuQe/W2nwZnusu7mlzlPHu5oJqVznoQMk3HF1B0pQz8krhiMuI
	 yu9PayiBXvG1jfglke6+GVV27ybV3L6U77s+g9KKmvUG7FX5C+6yAss5hHXDIsYqLIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323972;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ctTtO4Ct3d+sHmYsk5DX5SOoUaZLYUwVPIV+9pFOctQ=;
	b=Kthvj3cwWM54+dC0yzvoMztGnTb9duVF9B/ZqPQmCclk3TTB67YPwkZ0O7zs1q5mKSvi
	 8Ozmw8sYh49/2vHEJXkr3cIypAYFIG6xqzgK6+hQEMHrl/ANZk6lnijrmN56NPSwVOJaq
	 3io7ehkK1iKopKcDgfzaU0esIuWd+22LEMcIhQoniSubGtACjZ2hz5y4eT9ykPrOgLPOm
	 f59mCdb508znOtXkXPtgEmgLJN9KB/c/hy+8oz3MD71m/RhBWeoZ8aqBe81/fVOVZI9u0
	 iJ4/laLh4fygXiOIsXhteJSr6PmMbAmrByZyKZAE2dbVNdMfhgAsNJ/eeyy3G7ZgIfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iki.fi;
	spf=pass smtp.mailfrom=iki.fi;
	dkim=pass header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=lahtoruutu header.b=qi9iJANB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.185.170.37
Received: from lahtoruutu.iki.fi (lahtoruutu.iki.fi [185.185.170.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F378606A32C;
	Thu,  3 Dec 2026 18:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F378606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iki.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iki.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=lahtoruutu header.b=qi9iJANB
Received: from [192.168.1.195] (unknown [IPv6:2a03:1b20:1:e011::d301])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pav@iki.fi)
	by lahtoruutu.iki.fi (Postfix) with ESMTPSA id 4jgNzX4g3Sz49PwG;
	Thu, 03 Dec 2026 20:52:40 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi; s=lahtoruutu;
	t=1796323962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=ctTtO4Ct3d+sHmYsk5DX5SOoUaZLYUwVPIV+9pFOctQ=;
	b=qi9iJANBh5mSnskytK2NmGL3GItQzVTWPiJK/tYIQkwtK3Z2cLs8AAUBU+qELt7NSEElaP
	yKVl4BShk1qjECRQMNv1Uqpoca8tSJosmbakii9xkUfeirrIJJIBK7riI6JOrW7DmvDJ4d
	dzRbhmupHOWduPkqWO32iQIDNTZx5vrXqHHSN5yOiPRzDV99d2zjr3QW1A9lThT0XHNFOM
	XuDJWVldYmTGgZp4voYTLAebVfuZROhxmTsA3yPuY8m/S/Chns2aUx2Bn1bTAsQ6pGUMsa
	LRcS/tVYzUJobYqqN+4IOoby3S7dg5haxEeXzIfuOyxHPMnVhhA42hocWXgcZg==
ARC-Seal: i=1; a=rsa-sha256; d=iki.fi; s=lahtoruutu; cv=none; t=1796323962;
	b=YKFU64jDd17Oiqw67841W8FAtoU6XLH7huZs8JBIco7AHwiTZGr92XAVz4FvxJUSudobq6
	GiWneNuesNRbtiyTgx01gJye+6mg3VgM1+UcsvLBebkuwrtT1G4hfrnMnGwVsFvbYcIjgY
	85rz5rFJqpZB5cNFGjuhXWdFBvpRskq9cHh3ZcRXRk0xzNgyMS6jqbmlpESlgAd5p0uHwq
	l6irYKms9UdX465/pVDHBRPKK7hF8PbAQ+s2Ub02WZN5ttOfe1KRdc09I4Xzg19mCD+9PA
	jg+ngKYZWVv6Tt8TCN49XgpXEY4R2Qd10p85GMmyI37LX7Ra3EV3JKDxt7HtsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi;
	s=lahtoruutu; t=1796323962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=ctTtO4Ct3d+sHmYsk5DX5SOoUaZLYUwVPIV+9pFOctQ=;
	b=XlFqiAM824MYtvvFvSfb949k7oECEeUZrbnc/s0wWv6AEpSkvzcStjESvti2wycz0ZZl5b
	CUIvIF/kpo4NQuQWjxEWoT/tYEiVAcMUXey7NVvR+33DtxeGrMPSG5HfQ/YC+RWt+/Wi+K
	L9/vXY6/avOnU5N1e9zDvOmE9rImsx0sPcq29ctSRSn5b0LsaKtPMe6twacg5hDvnxSn73
	XSepqBqWhybwcXbp5sCluNOXI+taZ2AWapBP88YJWhd11/nAteNZb68uaGcT/0T/fM4tMU
	y4UkJvrECZ6bLWtRk3oNsYdh43JdEwTlfvYiqKSQwZEblPI1/Q5dqI5+nV8hzw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pav@iki.fi smtp.mailfrom=pav@iki.fi
Message-ID: <acb768544cbba05a6e97134d3b70756e1a7f1719.camel@iki.fi>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on
 req_lock
From: Pauli Virtanen <pav@iki.fi>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Sasha Levin
	 <sashal@kernel.org>
Cc: linux-bluetooth@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Thu, 03 Dec 2026 20:52:38 +0200
In-Reply-To: <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
References: <20261203105952.3324247-1-sashal@kernel.org>
	 <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
	 <20261203175322.4123696-1-sashal@kernel.org>
	 <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
Autocrypt: addr=pav@iki.fi; prefer-encrypt=mutual;
 keydata=mQINBGX+qmEBEACt7O4iYRbX80B2OV+LbX06Mj1Wd67SVWwq2sAlI+6fK1YWbFu5jOWFy
 ShFCRGmwyzNvkVpK7cu/XOOhwt2URcy6DY3zhmd5gChz/t/NDHGBTezCh8rSO9DsIl1w9nNEbghUl
 cYmEvIhQjHH3vv2HCOKxSZES/6NXkskByXtkPVP8prHPNl1FHIO0JVVL7/psmWFP/eeB66eAcwIgd
 aUeWsA9+/AwcjqJV2pa1kblWjfZZw4TxrBgCB72dC7FAYs94ebUmNg3dyv8PQq63EnC8TAUTyph+M
 cnQiCPz6chp7XHVQdeaxSfcCEsOJaHlS+CtdUHiGYxN4mewPm5JwM1C7PW6QBPIpx6XFvtvMfG+Ny
 +AZ/jZtXxHmrGEJ5sz5YfqucDV8bMcNgnbFzFWxvVklafpP80O/4VkEZ8Og09kvDBdB6MAhr71b3O
 n+dE0S83rEiJs4v64/CG8FQ8B9K2p9HE55Iu3AyovR6jKajAi/iMKR/x4KoSq9Jgj9ZI3g86voWxM
 4735WC8h7vnhFSA8qKRhsbvlNlMplPjq0f9kVLg9cyNzRQBVrNcH6zGMhkMqbSvCTR5I1kY4SfU4f
 QqRF1Ai5f9Q9D8ExKb6fy7ct8aDUZ69Ms9N+XmqEL8C3+AAYod1XaXk9/hdTQ1Dhb51VPXAMWTICB
 dXi5z7be6KALQARAQABtCZQYXVsaSBWaXJ0YW5lbiA8cGF1bGkudmlydGFuZW5AaWtpLmZpPokCWg
 QTAQgARAIbAwUJEswDAAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBGrOSfUCZNEJOswAnOS
 aCbhLOrBPBQJl/qsDAhkBAAoJEOSaCbhLOrBPB/oP/1j6A7hlzheRhqcj+6sk+OgZZ+5eX7mBomyr
 76G+m/3RhPGlKbDxKTWtBZaIDKg2c0Q6yC1TegtxQ2EUD4kk7wKoHKj8dKbR29uS3OvURQR1guCo2
 /5kzQQVxQwhIoMdHJYF0aYNQgdA+ZJL09lDz+JC89xvup3spxbKYc9Iq6vxVLbVbjF9Uv/ncAC4Bs
 g1MQoMowhKsxwN5VlUdjqPZ6uGebZyC+gX6YWUHpPWcHQ1TxCD8TtqTbFU3Ltd3AYl7d8ygMNBEe3
 T7DV2GjBI06Xqdhydhz2G5bWPM0JSodNDE/m6MrmoKSEG0xTNkH2w3TWWD4o1snte9406az0YOwkk
 xDq9LxEVoeg6POceQG9UdcsKiiAJQXu/I0iUprkybRUkUj+3oTJQECcdfL1QtkuJBh+IParSF14/j
 Xojwnf7tE5rm7QvMWWSiSRewro1vaXjgGyhKNyJ+HCCgp5mw+ch7KaDHtg0fG48yJgKNpjkzGWfLQ
 BNXqtd8VYn1mCM3YM7qdtf9bsgjQqpvFiAh7jYGrhYr7geRjary1hTc8WwrxAxaxGvo4xZ1XYps3u
 ayy5dGHdiddk5KJ4iMTLSLH3Rucl19966COQeCwDvFMjkNZx5ExHshWCV5W7+xX/2nIkKUfwXRKfK
 dsVTL03FG0YvY/8A98EMbvlf4TnpyyaytBtQYXVsaSBWaXJ0YW5lbiA8cGF2QGlraS5maT6JAlcEE
 wEIAEEWIQRqzkn1AmTRCTrMAJzkmgm4SzqwTwUCZf6qYQIbAwUJEswDAAULCQgHAgIiAgYVCgkICw
 IEFgIDAQIeBwIXgAAKCRDkmgm4SzqwTxYZD/9hfC+CaihOESMcTKHoK9JLkO34YC0t8u3JAyetIz3
 Z9ek42FU8fpf58vbpKUIR6POdiANmKLjeBlT0D3mHW2ta90O1s711NlA1yaaoUw7s4RJb09W2Votb
 G02pDu2qhupD1GNpufArm3mOcYDJt0Rhh9DkTR2WQ9SzfnfzapjxmRQtMzkrH0GWX5OPv368IzfbJ
 S1fw79TXmRx/DqyHg+7/bvqeA3ZFCnuC/HQST72ncuQA9wFbrg3ZVOPAjqrjesEOFFL4RSaT0JasS
 XdcxCbAu9WNrHbtRZu2jo7n4UkQ7F133zKH4B0SD5IclLgK6Zc92gnHylGEPtOFpij/zCRdZw20VH
 xrPO4eI5Za4iRpnKhCbL85zHE0f8pDaBLD9L56UuTVdRvB6cKncL4T6JmTR6wbH+J+s4L3OLjsyx2
 LfEcVEh+xFsW87YQgVY7Mm1q+O94P2soUqjU3KslSxgbX5BghY2yDcDMNlfnZ3SdeRNbssgT28PAk
 5q9AmX/5YyNbexOCyYKZ9TLcAJJ1QLrHGoZaAIaR72K/kmVxy0oqdtAkvCQw4j2DCQDR0lQXsH2bl
 WTSfNIdSZd4pMxXHFF5iQbh+uReDc8rISNOFMAZcIMd+9jRNCbyGcoFiLa52yNGOLo7Im+CIlmZEt
 bzyGkKh2h8XdrYhtDjw9LmrprPQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Luiz,

to, 2026-12-03 kello 13:01 -0500, Luiz Augusto von Dentz kirjoitti:
> Hi Sasha,
>=20
> On Thu, Dec 3, 2026 at 12:53=E2=80=AFPM Sasha Levin <sashal@kernel.org> w=
rote:
> >=20
> > On Thu, Dec 03, 2026 at 11:16:40AM -0500, Luiz Augusto von Dentz wrote:
> > > Can you give some more context so I can try enabling it in our CI to
> > > avoid committing new code with this problem. (No need to respin just
> > > want a lead to enable this sort of errors in our CI).
> >=20
> > It just needs clang 23 or newer. CONFIG_WARN_CONTEXT_ANALYSIS depends o=
n
> > that and defaults to y, and drivers/bluetooth and net/bluetooth already
> > have CONTEXT_ANALYSIS :=3D y in their Makefiles. They're warnings unles=
s
> > CONFIG_WERROR is set.
>=20
> By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors if
> I enable CONFIG_WERROR so I assume this is just checking for new
> errors in which case we need some sort of history to compare to.

There is LLVM build test (CheckKernelLLVM) with context analysis +
Werror enabled in the bluez CI.

CONFIG_BT_INTEL_PCIE=3Dy seems missing from bluez/doc/ci.config that the
kernel CI build tests use, so the build tests are probably not running
for this driver.

--=20
Pauli Virtanen
