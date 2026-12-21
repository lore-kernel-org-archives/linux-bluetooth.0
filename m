Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845822;
	b=2Py4mM+QluTYIQiovz041f7rwtICr3V8msWFXIQqPD0Vop9CRvwD7O2Aie2fjVasS6Kl
	 SUPh2KP/tjiMvE6EgQjdWCZ3cNgWDucOZf50Up0uMO2/6ky++a9ezEjTRUNrzQe3fPxi2
	 rswd0GpYMWsoShIp4sZ3pLAGn67zomKR6VMZiOIONZ+2G/LJQJzKPVizo/ORkqtvKXzoT
	 rxCqwx87ETkL96ZXPxiiGPEL1whHAJnGYP4tEEnHF6SD9FxRsTxc5fE6aUv0ZLjz7g/hB
	 JiP9Q80cTmaOdmyqZoCQYsOglNY8z9imptTuSosJXF6WVffDWVgv2BUIlbMyiGuc+DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b6uY3Fw5f3eJxoZSwVIsM1km8jbGGw0SX0lrhsxmALY=;
	b=coogzPMZ5Ze3dSZ4IFJVQTx28NioDqRKaueIomqg1B+xp6wTItD8Jh1Gnc/5rU1LY38Q
	 nLfGvDZmkja91sVgYXstL/Nt92tuMHcs9aa+TN/Jh+zCTYxMDZG/KvV3PUPovDYFnsYx6
	 xrYlG3/vkdSeDHTfEvUh7iVBv8noCEhSXiX1n59lFDG+SJwf/+ne/nIj/2jXI+3tXWuib
	 HS9fJ9AlYqryXTkkhvBm84Sr61GTk7DvlbZMSAZjOFhKC65Q0c2WweLQMu/2qd6k9/PSK
	 XBaxIajCLaMUTPUQ7CWJ3gLJNxduQcHHuQBX5b+EulEP6yrAoW3Q/wOUMYcb436AQlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=St+EBXQD;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D322A606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 09:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D322A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=St+EBXQD
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so281017a12.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 01:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845820; x=1798450620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6uY3Fw5f3eJxoZSwVIsM1km8jbGGw0SX0lrhsxmALY=;
        b=St+EBXQDdPYP0jyCbNKlTbgnTlbvdkrdxegjxSIH8B1OzZgzht18YBaVJWf5Eun9PC
         PjHLNSEGcljBmNAXWCd1nwOgBlx6LuaV3d45KeQNAIDQeF5YuHdcBWu4Fi2ncXyvN/N2
         WxwJjAsK1119R4SKLvuCg6pU0ERLD05EizAUy9iyYySFmmscMqn/dbyZ4uIuohZY9bYd
         ZHx+ph66RBcibB6XSGG2bnyK0c8LHIRue6dXb015EgE7sYleVxI1iO+LofdhAeNb/Xlk
         FY2UmJIJqx23/wuhra6+xQZfBh7dVMJ+WDwyazhk7s1SqwROzaGPoRUjHiPYCFNAU/U1
         fEkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845820; x=1798450620;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6uY3Fw5f3eJxoZSwVIsM1km8jbGGw0SX0lrhsxmALY=;
        b=VCQe4WkLAsqKwc6PSjSlCKMJy+QZkwl04U/Uelaqs8OxbzM87aPn7K0mFDp0Cw7xBR
         JMeo5tnSLROiW4IDpxxAw91hMTFpO/B5w1ldhK7CVQQqsUzO8Qsk4HXGQjphdpx2OUeP
         vaBB0oYwNtm0jlHy4KfIFBnhQd3k6CeuzLSk+EmE1IFZC2IppDKfFO0j21UIvBMf3sbu
         d2d8d0gU5L3gKlm/UnHEjjlWaxqyo4A+BoJPK/pKCRf8GRND2n/x9txPoRpk/stwukZv
         8zlJp3yzxPj30JgBifxdSTmSib79XHlbkrOfi4Ea2R3mfmZ7fjuglv38P+x8AzasuOj4
         l3PA==
X-Gm-Message-State: AB4q+uFqmAPeHivceRjy7eC1zfQ96rx+fIMseTWTRG+YVr34GTLZu2dm
	YORYC5K3/9C1BSauR8cAz2ZMXpLmNVxaMMJPsvMuz4XSDroylIFy6yCjoW/mxg==
X-Gm-Gg: AZFdTZfl3PFF11Zyp8dvTe5ibSK8B1/3u4/WZOXMTeOvKu7nFe2d2rLLWEWByv1xjek
	Janh8OiILRh8JqFifloEYvQgkC0BQuOKPKYTzuVoGBXkgsltAthh3blQWFrqW8vEKF8J87e1nse
	qGW1AgOq3mLz1BQxKA89P0dOEpEpckDbT2Eb79Mnn4C43CIBRWVrVHarHw5GJQNsCapGVAC6rQ4
	xVJYkI8oYzTbcqA5kTi9zTrJxJ3R90Hmhy5GdQhDfswtripNl63QG91GOjW9G+L5xBvwlzZortD
	hxMroaqXrzH07JeO508Du5PAmWQ6ofuZcfPq/YB9Lfr2yOrJ5HxxHILhKOJUqIyp/es68ehSeLw
	JAfMYRNyvYe8vUpWfElpiJDfHYNqV3oeWdU9DW0DTI1apF7Ju2edQSJ9VmoFVgEgINSebnTp4dR
	zp6FMHK0K0+pfgRYFkcsv1Ri6q+8nZ/b4EXXqacmEdtkz5HkJfRZrdtNTB/KSJw6oyFSbfu5GP7
	aSgi4FXI0rySjzAvUToPVLJ0NinKmbjXpO7mW9hlnXp8V4oax1cNsKDMyt5GekMS1TF+/bblGz4
	dCeKGOmesyrzh8e5uON996Njw8ccsk//ZGr/LGlYnc9UzWU/E5s7gPPcwuf7NdL6FEFWAScB19r
	niaFSGqzwyib1HkM+dOt3r5HFsn+57bxLqPGPzyqUeOMTWPyUOsjTBLipQDy8fBcVrs8dxhTtxM
	dUT7AeOkCWkLDa6i+IrJBUZEs+ks4ldGlWRGaGP99NbeAlGVP4+sgzvg==
X-Received: by 2002:a05:6402:c43:b0:6cf:237:3a4a with SMTP id 4fb4d7f45d1cf-6cf02373d3amr2626824a12.36.1797845820156;
        Mon, 21 Dec 2026 01:37:00 -0800 (PST)
Received: from amd.seeq.cloud ([209.131.115.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm940606a12.5.2026.12.21.01.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:36:59 -0800 (PST)
From: Jakob Stender Guldberg <jakob1379@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Jakob Stender Guldberg <jakob1379@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH BlueZ RESEND] avdtp: Fix rejected Close dropping A2DP
Date: Mon, 21 Dec 2026 10:34:43 +0100
Message-ID: <20261221093443.1228933-1-jakob1379@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A Close Reject carries only the Error Code, but avdtp_parse_rej() parsed
it with stream_rej_to_err(), which wants an ACP SEID before it. The
1 byte reject failed the size check and session_cb() dropped the whole
session.

OnePlus Buds Pro 4 often reject Close with BAD_ACP_SEID, so changing the
codec left the headset without A2DP:

  < 80 08 08
  > 83 08 12
  stream_rej_to_err() Too small packet for stream_rej
  session_cb() Unable to parse reject response

Parse the Error Code alone and release the stream as if the Close had
been accepted.

Fixes: 6763ebb3c231 ("Integrate A2DP work from Johan's and Luiz's GIT trees")
Assisted-by: Claude:claude-opus-5-5
---
Resend of [1] with no code change. The CI closed its PR after two weeks
without a review. This version is rebased on current master.

Tests:
- A test program runs a2dp.c and avdtp.c against simulated buds that
  reject Close. The codec change fails without this patch and works with
  it. I ran it on 71f224fd6231. The two files have not changed on master
  since then. The test program is not in the tree.
- On real OnePlus Buds Pro 4 with BlueZ 5.87, the codec changed from AAC
  to SBC and back. The buds rejected both Close commands. That build also
  contained a change to a2dp.c that is not in this patch.
- make check on 71f224fd6231 gives the same result with and without this
  patch.

No test in the tree covers a remote device that rejects our Close.

[1] https://lore.kernel.org/linux-bluetooth/20261204080044.4151850-1-jakob1379@gmail.com/

 profiles/audio/avdtp.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/profiles/audio/avdtp.c b/profiles/audio/avdtp.c
index c49ac9c0e..191ae12b5 100644
--- a/profiles/audio/avdtp.c
+++ b/profiles/audio/avdtp.c
@@ -3192,15 +3192,12 @@ static gboolean avdtp_parse_rej(struct avdtp *session,
 						sep->user_data);
 		return TRUE;
 	case AVDTP_CLOSE:
-		if (!stream_rej_to_err(buf, size, &err, &acp_seid))
+		if (!seid_rej_to_err(buf, size, &err))
 			return FALSE;
 		error("CLOSE request rejected: %s (%d)",
 				avdtp_strerror(&err), err.err.error_code);
-		if (sep && sep->cfm && sep->cfm->close) {
-			sep->cfm->close(session, sep, stream, &err,
-					sep->user_data);
-			stream->close_int = FALSE;
-		}
+		if (stream)
+			return avdtp_close_resp(session, stream, buf, size);
 		return TRUE;
 	case AVDTP_ABORT:
 		if (!stream_rej_to_err(buf, size, &err, &acp_seid))

base-commit: fc302ab6774cbf2ad20bd7a020bb0eff353863de
-- 
2.56.1

