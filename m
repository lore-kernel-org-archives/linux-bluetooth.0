Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.90.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075872;
	b=jSPX9rXU/jVKz7Ji1ixGgC4OiyKR+zI9KvgIGLoLOKZrJOrRKB2Mw0O0EZiUFNkNGNTQ
	 JEoPbqxhk2aJ2n7whAN13Das17n26xjZs0HnX8+1FFC3ebFdQa4n9UpixmJtk1IDCOV3k
	 ySfdJqdQHg5MZmT0KqB57/npCGoMDnu3WmqW+AG1iquRLMiNS2qsV/y5Jihe1K7qEp+vA
	 aCYSCAomUrDWiqIN+BMwugS6znLZ4IQyefmIvtPigCl20z0o3km1D+11kWNmn9w9QDI6X
	 ViKj4vFEZNa57bYA2AbFJy6D0fB2JyU2pFLKHTzQN+ISuACZw3aHIyphnARzv8kqJ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075872;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=SHBX7ThL9x1H1+VSUqdgOU+Uc+mEiPR/T7Za0YMG1vI=;
	b=smWZwyHY8DbryPt6ztfD+J4wDRcyNC6AbZmYawM1Y/uecT6b9CWK7arIvdV7qtqwXfe5
	 DigpUlhg0uh9MzHRmgvSK2b/jFhHYOf9Xn7W7x4nHyY6xAiSsooyImBwoGQ0m/m4fTDFl
	 sOcr99hASLjFKZqR0e36c+CSCpzLKjt6U2Q09M2yOY7cio4/Iw0rgWJI/LiEyWEB3V00C
	 kttRSD+wsgyEdJgRHLGk8ePQmyrpNXcq4Yql9nkBPVRa+EsRVGUpbNU1Bg+fldXEVANkg
	 ckRGAOktZGAzLRuAHGy4QE4HzIrSofwd88gIpBpxMfStUPXDq/hqK0IeNAuDeoimJJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=UC5N1vo5;
	arc=none smtp.remote-ip=57.103.90.196
Received: from outbound.ci.icloud.com (ci-2006g-snip4-5.eps.apple.com [57.103.90.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9E7606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F9E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=UC5N1vo5
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-0 (Postfix) with ESMTPS id 7A8281800291
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:10 +0000 (UTC)
X-ICL-RepId: 01a2a5ac-6cea-706e-9306-bb089e6ee9b3
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1798075871; x=1829611871; bh=SHBX7ThL9x1H1+VSUqdgOU+Uc+mEiPR/T7Za0YMG1vI=; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version:x-icloud-hme; b=UC5N1vo5TiZXjT3CuThrzPevpwiOi2scMQc60BjRt9W6i5FTm6ULtozhrTNdRtm8ZzZWmP/mNjRL84rfFsd/VNo+ae4F7ZaxPmTF8z2JmOgvCc7nzCe+fuH88/QjJlHPgpjjoEiO4D6uVSIQrT/iDY4xRCIEvaxO9XL00E+JIhkFexQwuH6qRAuXmvZuN+E7aFelNF9zlVDGePPcGDcIBgh7mvMsfQfy+eBoWUaCM465ivFr/rXmOVydPRS6PoqwxrAkJZ6IhFt2zGWV6cuPHC5D748bug9UAFhmdc0vvVSiQL5iX3xX2PUMJ9LGOuLyCWDZ18VqlGbWpnMr+96PyQ==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-0 (Postfix) with ESMTPSA id B65D11800238
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:09 +0000 (UTC)
From: Txema =?utf-8?q?Le=C3=B3n?= <soy@txemaleon.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 2/3] a2dp: Keep the other stream's setup on abort
Date: Thu, 24 Dec 2026 02:30:44 +0100
Message-ID:
 <179807584232.3673799.10845160483609710879.bluez-v4-2@txemaleon.com>
In-Reply-To:
 <179807584231.3673799.6263663728024223291.bluez-v4-0@txemaleon.com>
References:
 <CABBYNZL+su7JPP_qY05T5ANdQsOa9UqskbbynAbYS6S-GczBMw@mail.gmail.com>
 <cover.1797012617.git.soy@txemaleon.com>
 <179807584231.3673799.6263663728024223291.bluez-v4-0@txemaleon.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Authority-Info-Out: v=2.4 cv=crQOAF4i c=1 sm=1 tr=0 ts=6b2c75de
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=x1C4zziCqCbxjpHT2gcQ:22 a=NEAV23lmAAAA:8 a=CSL1YhnIq7yXF48tWEUA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX2QiNBGygrzGx
 oNyfCls+uThiGhrv1Ax8xlptN6kYztLTJG9F57484oaBVMnPKH6tqSPFDkaYZ8Wmw2Bt+j3OTDF
 Cusn62RtL+Pfkxuu3H7GHpxt9dT7SuY=
X-Proofpoint-GUID: oh7FmsbDk8bAdhj8wuevxWw03Bu0e9KS
X-Proofpoint-ORIG-GUID: oh7FmsbDk8bAdhj8wuevxWw03Bu0e9KS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX8mYp9T+E6by1
 Z8i1V5DdO/zcqls4ZtrVgV66aBpCU0tRD/dVS5JBI+HeSxrsmhPEh9v7WpW8i5aeKP/kQncD0Gz
 Vs10sB9lr4WdxC7zWKVWx7xIjhjd4zvH2RifVtn3ZVNxBQoozuDRi27wyjnDrY30e4eUYKka0hi
 ucczFbCz5+2+soBME58I0U8o7LGuYkrkeyMfsOS5xY/Yrg/a9qjgDVUCap4WHNo+DNVZXn+iG4m
 fX7zqCVTKlJAeuY7rvceAIgL+u/2/xgrqUCsBVoi97hv5aht8L6CegCHera0DZW7LEWWsj88FjX
 L/SaQPNjGjmJf4HOGnBcaEICwXYfCOn0NKr0iG59YmXpFSTXh8HJqHvtP05lBE=
X-JNJ: AAAAAAABVY+Z7CVngR++jJ5C/qvME55RVwaOfnmJmVrLTBEg+nXqQN5xuQvz0ly8ORiYl2
 mes1KZmqXLYGflm0uG2YVvsuK8ORSsiYJBU4p/dOUcO4vBm9bB+JguE53HgK1x/ZzD4TNv
 dhbBtCvZgJ3e9K9tbK1xFLujSgkae6UNsV9rCaLMGxdwCb0fvBoveP0Vz86cHOgtN+o2nz
 uL4GpFr3lIuwGaeoftbNv5r9hrYmiwfuZOl9i7I1DjOocSUcKK37ghZKc9xz0YKkYX98K/
 vYQL6k/XgccNTYvlx2vL8smJgPVX7tQ6E/UjQUfSHPlX3VI9eubvRHBwFCe5VLTmvHmQta
 m2Jro7lUgRmaFV4+p2/QLqOgveDX879CWDntLqHRWKYYUhgMH1Vyg7nZ5HXHtrKGfwSs4p
 WgQAAcGH5Ab6xgide9+AOi4sUnT1GwuinKlJtOjFLEgB5e2tXhYbynZ5loC1df8hZrOVLE
 IR7DYEMDeTI50Am9VLsWaWO+RQUY6B5E8PxtRv1QBoLcw00uIHWuZV1Wn2z1k7O9LQsBjr
 rQEJ9HCbOL6EjmdvlyOZWNKr/uIAv0ZxTzvx2r1MDb84ss0aaNkEz9KyViZvKCppUkp7TJ
 WyJZgFOnGRb73ge7bz938s5kX0d2XtIbz8gkV4U20TouiAFSDy+4YB4ryC/qF4ge1xKqT/
 mhOkrlgOAl8p3cwJhdhxG/MpkrRh8z7VVJlv7OZSl76yThhXdCY7Jr3GSCYFGSbKyblUnj
 EzypoIBE3xsqA22noqUgCOnI9nsxwWrUehtAFduCTM06uaooICvw5+Gj4v2FqEB/VfEOI6
 LLyKLTsIT4OQdztoBlIcLLSOYcfsC4ns08J0DB1hJ8QeTAWitTOmj5HDifcwDNsP/WyzPk
 +5eADoofliQxWaYGqDLHSAqVmnE0uv9NUOoyIWLXtOP393XuwmlNNu5n1hWSf69Zyl5smW
 RmxTi+A874Fwvl5nJYVhHYlhvCeOlEtsiEoKpaDeTg3fDWIYCDGM9V5basLz49JWtY+Vha
 cSKo6u2UbJl46za9ZrYYgXcRbSZCbG095XTSuS7WOhzOlpXyQVRVqdbaVGTDGhC6f+AU2F
 DydVpliW5MRMF3+HXM9CDLFN50E+AyVuf4DzdSfurM8rT9g18BQkG58Ib7Xk6hWxXEpN64
 oM+i/xiaI5rvTomE6nTYKF9KpDyU/dhLX1f7miVtfe7k2FP1yKTcbpCYTaUMOhkXIxhSYa
 V89F/IWHmYGlVw==

Removing one endpoint while the opposite A2DP role is configuring
can drop the last reference to the pending setup. A later rejection
then leaves that role connecting and AVRCP cannot be released.

Keep the reconfiguration path, but only release a matching stream.
On cancellation, detach the aborted stream and drop the temporary
reference locally. The abort reply can arrive after the setup has
been cleared or reused by a different stream.

Fixes: 2934e194f3ff ("Handle new ipc messages properly and adapt the plugins.")
Link: https://github.com/bluez/bluez/issues/2994
Assisted-by: Codex:GPT-6
---
 profiles/audio/a2dp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/profiles/audio/a2dp.c b/profiles/audio/a2dp.c
index d4d100986..e1f5fb8e5 100644
--- a/profiles/audio/a2dp.c
+++ b/profiles/audio/a2dp.c
@@ -1745,7 +1745,7 @@ static void abort_cfm(struct avdtp *session, struct avdtp_local_sep *sep,
 	if (!setup)
 		return;
 
-	if (setup_reconfigure(setup))
+	if (setup_reconfigure(setup) || setup->stream != stream)
 		return;
 
 	setup_unref(setup);
@@ -3546,7 +3546,7 @@ gboolean a2dp_cancel(unsigned int id)
 			if (!setup->cb) {
 				DBG("aborting setup %p", setup);
 				if (!avdtp_abort(setup->session, setup->stream))
-					return TRUE;
+					setup->stream = NULL;
 			}
 
 			setup_unref(setup);
