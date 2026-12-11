Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014336;
	b=Mw3ajD5SZL1cB1pAr4D8rwd8V8JQsHwvJoBt68VQJcrxXhZcsCeTh1Gk6MAgCEMxKSX3
	 XhHuYSMydRxbZRX98UQuVlx1rbB7GO6CPEMSC5gy7bD3fB/L03AgaT6O00blpF39U7u5w
	 xoVLA2/dTAj9W3kBLpiEkA6N5tHbAp0F0iHqPuiAQNayg0Pi0BX6bebLJ5WDLt5TiKJg7
	 9+c5OVA9gNsGMdJS7guOIKxnKJMat1moKDZ7Ld7Jx7Tcr0k0xm/y2NjpoV9JwP6t/GWcc
	 MsbM9LgCqO13tA9VvVKQWIB9RJLaMR+Sgm0+WvAL1AtLFZLIhes6rvyZIQxR7vXp65A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014336;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:In-Reply-To:References:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 To:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=voT9i1998dScrqAe1/8hpacQTjc8lYMMYkGNJh6M690=;
	b=cQj7aCF8xhPspWREm492iCID3GVECHK+J1JdEHSY83J6xkqcf/GZoc+xDFKjOa6gjpqW
	 AEIm34W8OLTeIyZZWd45hoGyniEFyb0a0MX1fgYr466w5F6r/p9ST3oPO6Oq5Cetd/8Uu
	 nDcKFyXyNIKQQ73yOwk+tSq/IaiAqK8VjzTF5DFKDbkWUO8BEHCKNX41eWi7zsSkc6XMb
	 m9YYa2Q+uyZZ2OnlSpP5n8FWHZqDtGTcTAn9fQvQpyMuymsg7YL6HFzAq1MKag4yr577q
	 H/K1iAzprjGu+A1BRvKnVKRrpmUlixAROcu0EKB0PlHUBZr1V8LEK1Ne8eZL8kTB2+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=gXBD7aeZ;
	arc=none smtp.remote-ip=57.103.64.53
Received: from outbound.pv.icloud.com (pv-2001e-snip4-11.eps.apple.com [57.103.64.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63462606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63462606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=gXBD7aeZ
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-0 (Postfix) with ESMTPS id 22283180026F
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:38:53 +0000 (UTC)
X-ICL-RepId: 01a26666-a9c0-7880-9e0a-9008569154b3
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1797014334; x=1828550334; bh=voT9i1998dScrqAe1/8hpacQTjc8lYMMYkGNJh6M690=; h=Message-ID:From:Date:Subject:MIME-Version:Content-Type:To:x-icloud-hme; b=gXBD7aeZuTtfystZg4xqcN0liocXdnQ6aTnnpDwOK3To4FL1SJUGSTaUDQEneW+VkdRoNwGWj4Go0npWVX9iNKE6vLvLk36MKZc301R8/TguY5ii37hKHgcy6m112nzRlwo4UkqCeEi+6x+dfv8cVR5cJlPs/UlTdqGelKCKovkE0KKDIGz8FL5aF5ikRToXW0RAeUl0J2xAMbRRDJhn+eUMYwk33iabHKRaZ91tz7XJ5foNVHWPncNAeFYsYz4DQlRIitD1ES47zpN2P4rsdifkVW1jelMJC+m+tTL1V/n3Pyvoz0tZkp9OLaAm8Uf82OgVhesBzUpgacSVNSEIWg==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-0 (Postfix) with ESMTPSA id EA3941800132
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:38:52 +0000 (UTC)
Message-ID: <cover.1797012617.git.soy@txemaleon.com>
In-Reply-To: <CABBYNZL+su7JPP_qY05T5ANdQsOa9UqskbbynAbYS6S-GczBMw@mail.gmail.com>
References: <CABBYNZL+su7JPP_qY05T5ANdQsOa9UqskbbynAbYS6S-GczBMw@mail.gmail.com>
From: =?UTF-8?q?Txema=20Le=C3=B3n?= <soy@txemaleon.com>
Date: Fri, 11 Dec 2026 19:10:17 +0100
Subject: [PATCH BlueZ v3 0/2] Preserve AVRCP across A2DP role changes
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
To: linux-bluetooth@vger.kernel.org
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX50gD03yeYc/E
 3LelNfH7wX1qASE0uDsR6pP+Ou/UDUKg6M69467W2sHoMmT27MlMqNVBGBeyR4+FkYi0GFTlLrW
 aFaxRiN5xTend4BJGqOuqY8oT8lTfM0=
X-Proofpoint-ORIG-GUID: 57CgfdTPA73bMZlY1MS-axNMJo7AU3cp
X-Proofpoint-GUID: 57CgfdTPA73bMZlY1MS-axNMJo7AU3cp
X-Authority-Info-Out: v=2.4 cv=DdyCOftW c=1 sm=1 tr=0 ts=6b1c433e
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=FWZx5dj72HHvF9NkQXT7:22 a=NEAV23lmAAAA:8 a=0Nz_exo_0WhwoBRi4aUA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX2EILT+QxdDbM
 fZjTkanLfj5O5FNJlgYZblfu/HgfVlhjuL8xWao8Ny3BwUjoZgkaoZQlbNxpjp/prMUwAMvuRvk
 qYIfHBqGzWWvBfHyjvl16rbCMVsNcEG2R1wggex+6eqy5xcGYT3xbc8IICtZYthqaYzIlMOyVDG
 8mYRGvTyblTJ8d+rMDfNsy6Wpf/ipAAyi66fmdodg/vw1ydZElu09dHaClpzmlCSTebrOZ5xDYn
 vHIPcET8kxexYb6Q2iIy/NcjaoiuQnZpsSy1973IJDmVNBKCgO7mg0FMULdYi0azynpz+vZOZc/
 zEguwy4lgqocEoxmNYBX+0B4gmb2VdbnKKsfRZavZd4zg9S1tPBObVh5Q6uIis=
X-JNJ: AAAAAAABSEKctq6WJsWjBtqqBONIbFIcV/tO1/pDjcO7b9raTwUwsY/185eIQBmwz9CV6j
 4sty8CkSqweEofXoNG9JYkfWQCKf3m+/AGtCkv+BilqvRi+AG+zD0uHPbpMPIfCwETXx/7
 n5vio3druHeIQox3Ocrzu6Hwjp6D/TIOdctJAJvJCQ5iNW4xHiUB8KCsaF58ofZZClsDgA
 K6xl7PFzlII7X6kX3KJpt3FBPTlyg4taDnQ24rkpxE+zNSXYYHXEwC6T5tSiZW7X5AFSse
 K7lIv0pFKntHYrGuIj58UGrpQx0uPNG14GpVWHyq/+0e7ICRRui8VEi49TUiECFH1R7/VE
 wlUss/q3VCx6tMbf54GJEeLXHLsnsG6+Bo12nalKNCV3zwH+sLmwyQNxqhUCTWG1i8DixG
 kGAK4hT0mwQlTmP1Z8D4sLZLbw7QPVP+NzzniC1eyKA/cOsn4bcZdQEN3lDezCWtTU1Un7
 4h1iCUZi0Mf83yDNxsPTsyYmssN8FL+pW2r+Bb+Pw7GV7YbXgdozx4xJ6+xra1NK9JUJO0
 ejg4Eayx60T02/X99sfJr0oiEmJ5cOKlYJlMa1T8IHNrQKD4cykA7efC9b+fXfnmnxjG6q
 vfsy95dw3KLfIhRKUYC0g3JLU+QcgtElswod9LPEjvFKb+54Bon8zddJpPtR0ZTzZ0WyQ0
 SHJZFkLC7tpYPuuAUD5Yr+SIXrGRKpWadl3TJD1Vsuulk1+NMwWHq5ELp0av01Sm4IT1FA
 It2RM2H1Onw/vUkvSivDTOJrrShGPiWyZ8IoWpjTuvCWegnXEOP3LOBfo1ekvOy1LF2bQy
 Erznc+t83u+4jXpKhBt8aa0IEn3PRjKSfS4DpVAFzCz27KO81hn90beXSEAQx2lqZHFtTF
 l7XzvChHqIsPrnHg29MihNaMkCvsm+HOoeNb1cFxjBO+8jT/RbtLsQdQvjsGD9qHYk97S9
 e9U7DMCG64apjR2ItkoYkjOEZ8AdAVFYB3IkNJmZVR9CWC7H0zUoJbTUmjF8abl9G2uKJN
 bXjLUx1FseJ6lEz16nHX4ds9cUPgW3N6diDShoyO9DyMrQQrHY1KvEFE4ekp2OntFRkIof
 pr9LUCUEeF4Yda54zgXN8XN+ipYWS6tJw4xlfvAaB8E/b7OCvSrsPA39ax20NGJCq07+eP
 /konAQEjLh+houJHwHVNWigLeR/B87zCXO/HjJE8eJP/2ihwF9+/NfU5gV/aiX

Hi Luiz,

Thanks for pointing me to the review. This series addresses
https://github.com/bluez/bluez/issues/2994.

Changes since v2, both in patch 2:
- Handle every service state explicitly and wrap the two long lines.
- Keep AVRCP while either A2DP role has a queued connection retry.
  Recheck after cancellation or expiry, including when a retry never
  generates a service state change.

I reproduced premature release after -EAGAIN before the retry fix.
With v3 the callback tests pass for sink and source retries, including success,
exhaustion and cancellation. The Bose QC35 hardware result was on v2:
after the reverse A2DP connection failed, desktop volume still reached
the active transport, and closing the last audio role released AVRCP.

I also reproduced the LE Audio BAP earbuds Acquire failure on
unpatched 7059c22 under the same test order as the earlier candidate.
Run on its own, the same test passed on that base. With this final
series on 7059c22, the standard functional CI selection passed locally,
including the earbuds Acquire case (59 passed, one kernel self-test
skipped by its own configuration check).

Txema León (2):
  avrcp: Complete the pending role on session loss
  policy: Release AVRCP after the last A2DP role

 plugins/policy.c       | 173 +++++++++++++++++++++++++++++++++++++----
 profiles/audio/avrcp.c |  26 +++----
 2 files changed, 170 insertions(+), 29 deletions(-)

-- 
2.56.1
