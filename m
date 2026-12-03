Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.185.170.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796326338;
	b=xWJ0cz73lwC2Wl2LDHl5YDcdSI/3aOh9E2w/bHzHmZQqyLW82Ru1lrR7MVY4Rw2Kn83+
	 iHVaeQs4EHMkWyPS1wUl52fmIcaUsRoKxaNfEoUzl+6zhkxK/dr9GMgTz8ULwgf5LzXC3
	 n20v491IF12viq/5oBIWalaPJoDsdzEJdVO5n5rYgYEWjfx4uK8zgcVrbecXGEm0LRpVP
	 MfQr5OQn+AnWVmy21PQCvJ6wHKrWAl1o9mRa1wwwyp+7zlryvQ/jNLILeVTP1q734Kwyn
	 6EfkrPPNdIIoonQEj/Jph43Ri1LUHbVygmqjO7mQy4RML9++pPd/2QKPCIZNF9U9F5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326338;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=yv4XTeim6HOidea7Rl+MmfxsUDoM/WYQTDaj/AzwNbw=;
	b=3MesNYIYgGO52r3vbKGsWDS5znMCsApZJOZ+sOQAYjW/5r7TRP0rTss83AeQ3nNz0Ghe
	 u+l9/aAN0MEDqVftkt9xcR05rfh5CXOJdRmSRFwhaP+VA4JbomuS5ak4jnT3Prm7GBkym
	 pUlOixqV5nPXTZ37Ra3ghwDKVeQd3qfnmZNXkTdRMBvH54CYSDgGm/N11v2G81VPT2mcn
	 KcJOAfSVNSE+rcTIBSa5J1HkimTtB52PlBZq9lWh6BtaseSEuR20omUYF5eI0wOagEw6j
	 Q/zGLpR2IyIr6VGwnd77sF/0kT7NCJDefOoiAnS76xhgmWpgHrIzNPSnDTHnKysRZZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iki.fi;
	spf=pass smtp.mailfrom=iki.fi;
	dkim=pass header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=lahtoruutu header.b=uDjxTE+S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.185.170.37
Received: from lahtoruutu.iki.fi (lahtoruutu.iki.fi [185.185.170.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799FD606A32C;
	Thu,  3 Dec 2026 19:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799FD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=iki.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iki.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=iki.fi header.i=@iki.fi header.a=rsa-sha256 header.s=lahtoruutu header.b=uDjxTE+S
Received: from [192.168.1.195] (unknown [IPv6:2a03:1b20:1:e011::d301])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pav@iki.fi)
	by lahtoruutu.iki.fi (Postfix) with ESMTPSA id 4jgPs639VXz49Pwg;
	Thu, 03 Dec 2026 21:32:10 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi; s=lahtoruutu;
	t=1796326331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yv4XTeim6HOidea7Rl+MmfxsUDoM/WYQTDaj/AzwNbw=;
	b=uDjxTE+SqJFPiLAk0XY1OjEn43hTq7OubFCdmOs4s5pWD1hrloiau72atnXvxCPTuzh4vs
	lQoeGFQQ4NRQPv1bOEhQFba6NFmdNM1Xp6P7LEDZ1+rp0pMlDKwQDbZpSAA8GDQ9MiW3BP
	pg/fNX4B77uzk+Y8nolUsq3o9LLO6HQmMbXX2qRudxwpexDHCqck5XzHXHyKXV+X+AF/CW
	5biBfGvB4as9X3gDKodgnR7wXP94AybX3LOg+p5Sx8WX2fuU7uwx9yNy+GjmlZqfpN393d
	no6x6gq5m6aPuSxK7DKN5KwnV7bZGdfVB2RT+4i71yWHq/s0vs7mLMap09XBgg==
ARC-Seal: i=1; a=rsa-sha256; d=iki.fi; s=lahtoruutu; cv=none; t=1796326331;
	b=RP9KF5dOA0T0EbsDtRD6rDw3C1KYr8QtHx1aBZxa2MJ95Xq6qGys1CnO2nPK65wyEpLLkM
	eGLyJ5DTRavemi0pO0HKhaSFarY6ha7bi2Z3Wbkd+pbd1SehdJtLfk6e3gquMQuxb2sidI
	SJCyrJSprZ3au4rlLuz2NwTcEPz0c2tcOcl7NyETCBXcC1CwjilPR7yCogVOL0ZLdPXhXN
	EXxF5yHBldWe4RTFz50xU1ZD/TKDWxlPyYgu99JiMOzlBKvnNq/+z141NnL9Lv1fcKAqeY
	U73cmO9q70CW9G2m23+5MjUQtFYnOxb73eVberlegqWqMKCMACJi3sVcR/nQ8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=iki.fi;
	s=lahtoruutu; t=1796326331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yv4XTeim6HOidea7Rl+MmfxsUDoM/WYQTDaj/AzwNbw=;
	b=iKikLgeNpGiPM7G7sADr+4RMF4Wixbk8OjjphWf+weX3lCzhwQS5Q04tj2pEGMhf3vUGPt
	mPFaxkElzSzPSMhtZ11GjzXQ/U9zdDgARZ1m7ir9w1I+Uj45zLcJeF4CVHk/m9DIhDtILV
	6ZnCyq6HDIRoXArZcwOudgWjcKPCdzbV2GFFhJlEuRC6NwGBTxTJ/53Ll+PE7l+0WollNF
	6xaM+hOtQhjjUcmxMm/rpt9fRS6hawdL6RG+G2oXwpdGOugtwxwU6RgdmD2o24lUmsk47I
	3JlpYPF8HP7WYBFGguPsy6J0Z3ok37iTCT8DBAUiQSbw8EpE4vk14UFPIdTJmg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pav@iki.fi smtp.mailfrom=pav@iki.fi
Message-ID: <cc8d1d444412d72d72808b05cb6555f40d9ac857.camel@iki.fi>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on
 req_lock
From: Pauli Virtanen <pav@iki.fi>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Thu, 03 Dec 2026 21:32:09 +0200
In-Reply-To: <CABBYNZ+LeyRQSiVR4EbLvqtMbH6OMPp-ZCaMPY5w8ygWP0gFtg@mail.gmail.com>
References: <20261203105952.3324247-1-sashal@kernel.org>
	 <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
	 <20261203175322.4123696-1-sashal@kernel.org>
	 <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
	 <acb768544cbba05a6e97134d3b70756e1a7f1719.camel@iki.fi>
	 <CABBYNZ+LeyRQSiVR4EbLvqtMbH6OMPp-ZCaMPY5w8ygWP0gFtg@mail.gmail.com>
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

Hi,

to, 2026-12-03 kello 13:55 -0500, Luiz Augusto von Dentz kirjoitti:
> On Thu, Dec 3, 2026 at 1:52=E2=80=AFPM Pauli Virtanen <pav@iki.fi> wrote:
> > to, 2026-12-03 kello 13:01 -0500, Luiz Augusto von Dentz kirjoitti:
> > > On Thu, Dec 3, 2026 at 12:53=E2=80=AFPM Sasha Levin <sashal@kernel.or=
g> wrote:
> > > >=20
> > > > On Thu, Dec 03, 2026 at 11:16:40AM -0500, Luiz Augusto von Dentz wr=
ote:
> > > > > Can you give some more context so I can try enabling it in our CI=
 to
> > > > > avoid committing new code with this problem. (No need to respin j=
ust
> > > > > want a lead to enable this sort of errors in our CI).
> > > >=20
> > > > It just needs clang 23 or newer. CONFIG_WARN_CONTEXT_ANALYSIS depen=
ds on
> > > > that and defaults to y, and drivers/bluetooth and net/bluetooth alr=
eady
> > > > have CONTEXT_ANALYSIS :=3D y in their Makefiles. They're warnings u=
nless
> > > > CONFIG_WERROR is set.
> > >=20
> > > By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors=
 if
> > > I enable CONFIG_WERROR so I assume this is just checking for new
> > > errors in which case we need some sort of history to compare to.
> >=20
> > There is LLVM build test (CheckKernelLLVM) with context analysis +
> > Werror enabled in the bluez CI.
>=20
> Is that using clang 23? Or do we need to update the container to use
> that version?

Yes, it is working:

https://lore.kernel.org/linux-bluetooth/6b0da550.18b9987f.3871c4.950b@mx.go=
ogle.com/

The only problem looks like the intel pcie driver (and possibly others)
is not enabled in the kernel config.

> > CONFIG_BT_INTEL_PCIE=3Dy seems missing from bluez/doc/ci.config that th=
e
> > kernel CI build tests use, so the build tests are probably not running
> > for this driver.
>=20
> I guess action-ci needs to be updated then.

--=20
Pauli Virtanen
