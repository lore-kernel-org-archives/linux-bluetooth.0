Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.210.214.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983732;
	b=CYAQrp98anEVnK7uJbRxGDme8KgBQmTg6HhZsp7NycTfdsk0XwMz+YvYEpBiGGiIFFcc
	 lQCIbpCaZqrenpG9uE5w+vt4SFsY6ynos1So2uAlM7EmhzRjaqs9Euvs0GtotAMW7P5Ze
	 V8JTSseH1YjUh8q3A8CDq8VQlO15ywYy0BnKe+fX5MhprC29v7GcAJP6/w5Gge+vQD0Ql
	 vPlbhvenrXKsvPWp9ZwskfCF1VIpO8dfA6j6XuV1TWVGg/hlpTySRNJvMvGPRNLRb7PFp
	 pSv2bqcm8heNPX4MPPPtW0W/NTKDWGdW2ODH2ZbHuXKRSNPraFpoiiAdNqT0ku580TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=D2w2iHbhgpsi5thLd/JRCvBdkgWG9WO8QhL034HDt+s=;
	b=2ZovFYTtfozj/c6Sbl0HyRQoRoba2xe6T13Hujp1LpOC/9SfPb3KWNfJ0IO7mR0qUIM/
	 wtHdKo87nsETfc2iKNMnu+UgMJnGq8hOTkcckJAW7bz2kZQ8fkLJwXUe9Tp94dMBXhriJ
	 wTJlGl2xuOmvnwePSTRnSczuFgplSdZjvgHvYzLVZJsFUd6Ul/easxUAQegAm3rO/c/WF
	 Mm5v+On8QSrM1XPBSAruPsDqBPC82XLQRg26XNgZP+YthBIE4QnG/zklTu8UJjzWyv7m+
	 dyLdtguYNdLSUFXOXwEHZgft4FCx0LOHINu1YCraRtrsCjtOe3dnXtEwi72jQ7VhAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codewreck.org;
	spf=pass smtp.mailfrom=codewreck.org;
	dkim=pass header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=bQgvSsbz;
	arc=none smtp.remote-ip=62.210.214.84
Received: from submarine.notk.org (submarine.notk.org [62.210.214.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D476A606A684;
	Sun, 29 Nov 2026 20:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D476A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codewreck.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codewreck.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codewreck.org header.i=@codewreck.org header.a=rsa-sha256 header.s=2 header.b=bQgvSsbz
Received: from gaia.codewreck.org (localhost [127.0.0.1])
	by submarine.notk.org (Postfix) with ESMTPS id 7CD8C14C2D6;
	Sun, 29 Nov 2026 21:21:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=codewreck.org;
	s=2; t=1795983722;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=D2w2iHbhgpsi5thLd/JRCvBdkgWG9WO8QhL034HDt+s=;
	b=bQgvSsbzmq6oS60NxTFIZ5VYO+iCzEBH0TISasa52jJrjbTZ723oA2FwPlN5b2+vntiWjD
	0084sh8i+pbjiKp3DrA+6FSNfzWBa9xQdmmVDSqnhfI/e/+3v1AnfqxXQdhtoOGAAg+LZf
	BumGWzZ4ptXmcFQnSz85Y5G+3mg9Zzqp4DbLUhyomtTRz5twAPOVpVNXqa6xEoy1aSVdgy
	4SLim3gQOo/DLWz18yAesTm7Mo4lcAijlomOhZ6rMcDR1Uu+cJy4R7hkoNDL2ShJuFFe+6
	lTk7ONjOqh3sH5B/r5tRAviYm2qmC7MVl3YEkK5n7JgVoCahsE6KJ/Rp4z0egw==
Received: from localhost (gaia.codewreck.org [local])
	by gaia.codewreck.org (OpenSMTPD) with ESMTPA id 6fca488b;
	Sun, 29 Nov 2026 20:21:57 +0000 (UTC)
Date: Mon, 30 Nov 2026 05:21:42 +0900
From: Dominique Martinet <asmadeus@codewreck.org>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, luiz.von.dentz@intel.com, eadavis@qq.com,
	marcel@holtmann.org, linux-bluetooth@vger.kernel.org,
	syzbot+10bd8fe6741eedd2be2e@syzkaller.appspotmail.com,
	Dan Carpenter <dan.carpenter@linaro.org>,
	Dominique Martinet <dominique.martinet@atmark-techno.com>,
	Salvatore Bonaccorso <carnil@debian.org>,
	regressions@lists.linux.dev
Subject: Re: [PATCH 6.1] Bluetooth: L2CAP: Fix corrupted list in hci_chan_del
Message-ID: <awyJVs8v4eaeR8Fh@codewreck.org>
References: <20261127080307.3214776-1-dominique.martinet@atmark-techno.com>
 <2026-11-28-1-daily-reply-0024@kernel.org>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2026-11-28-1-daily-reply-0024@kernel.org>

Sasha Levin wrote on Sun, Nov 29, 2026 at 01:59:51PM -0500:
> > This fixes the following trace by reworking the locking of l2cap_conn
> > so instead of only locking when changing the chan_l list this promotes
> > chan_lock to a general lock of l2cap_conn so whenever it is being held
> > it would prevents the likes of l2cap_conn_del to run:
> 
> Thanks, but this is superseded by the copy already queued for 6.1:

This mails predates your copy, but yes, I was too lazy to reply to your
notification just ignore this. Thank you for taking care of it.

FWIW I checked we resolved the conflict the same way (give or take
whitespace), so feel free to add a reviewed-by to your queue if that's
the kind of things you do, but don't go out of your way if that's a
hassle.
-- 
Dominique Martinet | Asmadeus
