Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390518;
	b=fxMuRrGpzH6VL+YKKAFylAqfcv2pfJIPhuff11OSNK3F/rskSy1MZTjtR/3yxOo/2BGD
	 BTgq72y3F19rpXfFo/cv2Uh3NZKQxbZKteqfjuu1Z0j44WT7/jWmrLF99RKTVaTKT41GL
	 WcY5pnEbX7/hpjHKn6Ur5hVw2vB1wizgw0kZU1sM/bFmqqTeEM/k7zbD2oUb1qG60HNPK
	 BBSbE6w1lndnl4pUi2V6BFH+H9O/pwr8p8PsTWyAaWAe749/w4u0QKuadA+bvYCd24rem
	 yNK8sOAB2rGxkQEUvqhD16Xtic5SNOLY9WFvEE8Gv256gbpB3WNPcIV/mxlZcpnXnEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390518;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=44BFnD/f2pRSJGCA1RYHJW5RHwXNyRf/cQRpQ56JXEI=;
	b=O6dedrODZwU32ZMt8yBOR5yi+w7ZWk41L1iPDJ3vaKeglt/NkjAfWLQmga/edf5ESMVv
	 decSYyLOVURLFTt2OJxI/x/PlFbFC2WXMQkaoRq4GIY6rUgYYYY9cxyq5dzXVWaB+IlbP
	 r2KxwF62WogSW8psPw4Tv5kacxGi3hptpp+/Bzc/YRapheuj3TabmkHKPP6nDmWl8ZrI3
	 V/Bz4k+BGhSfA0M/JGNGXAkuG1m31Y7AxS8uzFLk+G6xS2H0o9qwwsfhfnZCuCCRvUaZH
	 Fo+IUc+RaEJ+5BTGKlk43IvAHcRluiP4AfAH9X1X/dz6WgtREhzIcBb2iEwfFMo34ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vincentlarkin.com;
	spf=pass smtp.mailfrom=vincentlarkin.com;
	dkim=pass header.d=vincentlarkin.com header.i=@vincentlarkin.com header.a=rsa-sha256 header.s=purelymail2 header.b=CGZkzfCK;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=hwsfNfsg;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDB360A262E
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 03:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDB360A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vincentlarkin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vincentlarkin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vincentlarkin.com header.i=@vincentlarkin.com header.a=rsa-sha256 header.s=purelymail2 header.b=CGZkzfCK;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=hwsfNfsg
DKIM-Signature: a=rsa-sha256; b=CGZkzfCKNu59SyzTcS1JKCBiADWjaJjQB/Ysf+12XXG94X/Kjwb4HniAI6Ivjhe96tIJoDVY+0XOBNpGZYQbWOV/v97GjLJE18Q27+vO/SwangYoG0mvgHZq2aDXPQlDIK5PjEdlfdnOmdO9/ZKZTNpRZrcjMQ6A3WDwifhzZCKXqxnX7eGkYGlDZrQYclBr0asaRGhKRlyjFx2NzX68MoCV0pCZLgxyOZygF5bcHpF5joweXUBWeRj8nC70VK58t/+pUf405R/LOUvAe41fib6aXS/twqunXEED6e07yaflqoQWrtJaKne1KaBdpstZFDMtcTAe5UfoZewa0wbxxQ==; s=purelymail2; d=vincentlarkin.com; v=1; bh=44BFnD/f2pRSJGCA1RYHJW5RHwXNyRf/cQRpQ56JXEI=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=hwsfNfsgusr8NZZjZcTBByMosMGI3tb2s6wh3VFcdSuiq4Z9zWKpj3w6cKGR6QYKDf9HRkRt7RO3qmsGrc6DgIidS8XvACgoNr1e/9LvuZcTMgJ2Tuvm1KFzprptsyi7HIJ0Z5NaFepQ71sQZlyG2hwUyj4sJL6TpSgtF6vdtiS3D9807vnsfREaGxq+bjCo3ievMhTctU9/pqTEpJPRAZYk8kagjHAWJogvEnVMs8PwhTi+0KqLSi2WKm2OangVfLpJJcHjH4N6jjP59CK+oKiWvzmISqeyieMg860VtNqk1wEfg0GP7ahSXfR8vz9qIZnhLON4wbmx6jGAriybdQ==; s=purelymail2; d=purelymail.com; v=1; bh=44BFnD/f2pRSJGCA1RYHJW5RHwXNyRf/cQRpQ56JXEI=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 378115:29859:null:purelymail
X-Pm-Original-To: linux-bluetooth@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1944130122;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 16 Dec 2026 03:08:31 +0000 (UTC)
From: Vincent Larkin <vincent@vincentlarkin.com>
To: Diego Francio <dfrancio@gmail.com>
Cc: luiz.dentz@gmail.com,
	marcel@holtmann.org,
	linux-bluetooth@vger.kernel.org
Subject: Re: [PATCH 1/2] Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
Date: Tue, 15 Dec 2026 21:08:06 -0600
Message-ID: <20261216030819.26282-1-vincent@vincentlarkin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261027164359.460369-2-dfrancio@gmail.com>
References: <20261027164359.460369-1-dfrancio@gmail.com> <20261027164359.460369-2-dfrancio@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

On Tue, 27 Oct 2026 13:43:58 -0300, Diego Francio wrote:
> Add a quirk that makes ll_privacy_capable() return false for such
> controllers, so that the resolving list and the related commands are
> never used, mirroring what le_coded_capable() does for
> HCI_QUIRK_BROKEN_LE_CODED.

Thanks for this patch.

The Actions Semiconductor ATS2851 (USB 10d7:b012) needs this quirk too.
Its firmware doesn't crash, but address resolution doesn't work. With a
bonded phone's IRK in the resolving list and address resolution enabled,
the dongle reported all 73 of the phone's advertisements in 30 seconds,
but always with the raw RPA (address type 0x01) and never with the
identity address, so the phone can't reconnect. It also rejects LE Set
Privacy Mode with Unknown HCI Command, even though it lists the command
as supported.

I tested this patch on 7.3.8 with the quirk set for the ATS2851: an Xbox
Wireless Controller reconnects and works, and the Set Privacy Mode
errors are gone. I'll send the btusb patch for the ATS2851 separately,
on top of this one.

Also, if there is a second version of the patch:

The comment in hci.h only mentions the Hardware Error case. Maybe say
"whose firmware crashes, or does not resolve addresses, once the
resolving list is programmed" so it covers both controllers.

Your 2/2 and the ATS2851 patch are both marked for stable, so this one
also needs Cc: stable for them to apply there.

I used Claude (claude-opus-5-5) to analyze the final traces.

Tested-by: Vincent Larkin <vincent@vincentlarkin.com>
