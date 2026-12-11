Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970582;
	b=d+Us/8Fo7nkyq3tRnFRbSag1BJvQOEisHsVE+ft/hf28wxVa5ZTKNaLSMy8z616t0HdW
	 DPz+rj3GTE99J9KB/vNEt5OzagwXSIpUH5NHNkin5HtAb421u96mLABvAdOKldTDSCxJU
	 7pPwVtAmtNm+IOLr6dF3rJQR8LeEb54fslus/gaV/UMZew3JWJfmYO1LRDV6pMjiq41b2
	 S8t+TdcS2qk6WmIqd2Ih7dKumuWlMrycfQ2we0YcrCqxa+V12u7ZoLrHlF9R6LffYuDvI
	 aMXqP7Mcicjt1y02j5bv8SdXNEyLGP7p/t1978vLFsQfeKYYCjY+d5Slvdg8bNg/cgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970582;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4V/870I8k8IvmWlRRf6cjDdTbIzrq1KiKHfhILSxy9c=;
	b=WYV4VTuW4g6kPhvXeExkDdxrRS0s/ERM/jSR22lxe+YLbFdqD+RRXJIN8YnZcuXN4V1d
	 Q8Nhe3r+dPCmz3CRcPJHWN+hQaUoyf0/yIK8SbwLhC45vOrCGmTl3BX5bpFk5MOj/N0rP
	 KfU5qjIgoX7IwQtusCqpmsw+3iaWpkXudnES1QyoT11xhRuDsEL8zO5zihLBiqeIEvP/O
	 b18t3ljSUromIN4DGAADwYqg6tL3zbRtUc5rVxxfPorSkO6DUgFEG9v7u398k0xQxaMyE
	 WVujZvn3JByIApOY8jRoHXJmpQF2PuXrYcyEmReaMHWJFCy1IYJa2iCTPB67/su3I4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="e/fwd/y1";
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A76A606A682
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 06:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A76A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=e/fwd/y1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796970579; x=1797229779;
	bh=4V/870I8k8IvmWlRRf6cjDdTbIzrq1KiKHfhILSxy9c=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=e/fwd/y18bo9yQ79yMTPKie9Yp+pyMSgIo0/nPRtF5XPVSseyA/jIF0u3enwZ1mtA
	 f0Ydz5qOy831smg2w1Sp9LDMntFhgm7p5Kb4S451KMtCpLqfOdMTzgC1Tc3yQt3R8B
	 jC7N2utJciLVVVkIZJuNXAAqsJ2pNAzQ2GyMRlocyM8U7O1ZQMkyyXjDjUl3dHP6Ut
	 G14QDBUvg2Rb6STq13paaGHY5BmsLkQoo9qWwVo1cftH49AxiKT3EL4u0hImjRSlTT
	 mqe772FbdfEGVI51nA0Tso7HVQ7uNx3JSoxmmN2OGpbQsBkfOT/aRR3FGpWXQqrFzC
	 6lpVscXdbis3g==
Date: Fri, 11 Dec 2026 06:29:32 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, Andrea Mastellone <artu72@gmail.com>
Subject: [RFC PATCH BlueZ] profiles/audio: Request ASHA connection parameters at attach
Message-ID: <20261211062837.22768-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: c652daede2c41cd7c2fab462b35ea5fca2d861c3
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
Content-Transfer-Encoding: quoted-printable

Request the streaming interval after ASHA attaches, before the audio
client calls Acquire. This gives the controller time to settle the
interval while the client prepares playback.

Keep the Acquire request to handle interval changes after attach.

Fixes: c26389c466a0 ("profiles/audio: Add an ASHA plugin")
Assisted-by: Codex:gpt-6.2-sol
---
Base: BlueZ 7059c22db485a2586c274a810df6489b011264b6.

Observed on the same kernel and audio stack:

Metric                         | Acquire-only | Early request
------------------------------ | ------------ | -------------------
First 20 ms request            | At Acquire   | 6.1-11.3 s before Acquire
STARTs after a 20 ms update    | 0/6          | 4/4
Worst initial host packet gap  | 147.5 ms     | 40.3 ms

The packet gap is measured within two seconds of each ear's first
START. These are host-side measurements. The early-request build
also gated START on the interval and retried interval changes.

 profiles/audio/asha.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
index c593248..2d6840c 100644
--- a/profiles/audio/asha.c
+++ b/profiles/audio/asha.c
@@ -65,6 +65,15 @@ struct bt_asha_device {
 =09unsigned int resume_id;
 };
=20
+static void asha_request_interval(struct bt_asha_device *dev)
+{
+=09btd_device_set_conn_param(dev->device,
+=09=09=090x0010 /* min interval =3D 1.25ms intervals =3D> 20ms */,
+=09=09=090x0010 /* max interval =3D 1.25ms intervals =3D> 20ms */,
+=09=09=090x000A /* 10 events' latency */,
+=09=09=090x0064 /* 1s timeout */);
+}
+
 static void asha_send_interval(struct bt_asha_device *asha_dev)
 {
 =09uint32_t interval;
@@ -193,11 +202,7 @@ unsigned int bt_asha_device_start(struct bt_asha_devic=
e *asha_dev,
 {
 =09int ret;
=20
-=09btd_device_set_conn_param(asha_dev->device,
-=09=09=090x0010 /* min interval =3D 1.25ms intervals =3D> 20ms */,
-=09=09=090x0010 /* max interval =3D 1.25ms intervals =3D> 20ms */,
-=09=09=090x000A /* 10 events' latency */,
-=09=09=090x0064 /* 1s timeout */);
+=09asha_request_interval(asha_dev);
=20
 =09ret =3D asha_connect_socket(asha_dev, cb, user_data);
=20
@@ -500,6 +505,7 @@ static int asha_source_accept(struct btd_service *servi=
ce)
 =09=09return -1;
 =09}
=20
+=09asha_request_interval(asha_dev);
 =09btd_service_connecting_complete(service, 0);
=20
 =09return 0;
--=20
2.56.1


