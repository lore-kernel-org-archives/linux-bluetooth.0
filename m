Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745771;
	b=4R0THhfIOOgMfDBpjpYnyex5dD6ogmJIJV/iUV5OYNLqh8iu8onr0z8CQe2jlLLQvXlO
	 2/5QhzAV+O/ZtXP4UYtIHIColCrlXZvINNO8UxgV+UkEkAb/f5fc5VsSrRPa/tNhEElyT
	 LUdzA0ynk/kXtrE8YiW0Ht4tLxbDjlpF9GkOnId107RsVv6lzRvGRlYGhobBmdV1jBask
	 3QE8lm0l/eGOIWCOLZHjj69866JL7Y+1O7OPzf6wf2Wx3TxfMtHbgiDZtwfxOT1oR+3qR
	 6A2J38KI1LwpTc97CIHMKVVjpe8UKHtqlPUV1lh3J1K4XoxQouVgqikFBwS4r3QodOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7KdDBr/ad5GXUrQTlZFmBsDPnqDR+ZLk1MZVxs4IPfk=;
	b=q0oWMpo25RTAwNyLbzYEtVjB5v+cqjNFDHgH/SNsbVnHEGAX6OSj4FG1fK3hbFjX9egM
	 NZ6EY+ISyCGnI5vIpYlegbxijk6/4wu2Y94YSpg1rj+wq97a6kAOp4X3ijk7/TmXNdKWB
	 HOrOgHcmRf831Ht6kzREq2cWdZv6j1ARwdWlOL2qt7KJGmnU9cbXme6ccno8tL3dxPatB
	 tZsYywgRREJMmgbs7Md+G40PvmzKBRacCENnawtxe1NEvVluohinMLiesfUEg52L/EWu7
	 oUJ8zztnSbEF77ee+JZFi0hi+hripgpsVa5Xus8QxPLfakWEr8fA+ayw0BWNS5suyOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0MKWs5b;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C77606CFAF
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C77606CFAF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0MKWs5b
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7d2dbe5c4b0so1433071137.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745770; x=1797350570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7KdDBr/ad5GXUrQTlZFmBsDPnqDR+ZLk1MZVxs4IPfk=;
        b=z0MKWs5b/pr71h9mgxvPKpHgtzDKM/39FJvuXSx+kT0E60eFDWSzVFM789984ML68W
         apL6sak23hjUT2Q7llwMEuusP3hYrJqbnHEb6N5hI0WEI0+xdaoWZZsm4OcjppBK8AmT
         oTnNlHQs6A1ysN0MQO/6amt4Inmt7m/RGidzfLI4wAHL3CnRmNmqOCEIagOoBAO1wBm2
         DWJpxTCScyNA0JnC/vEZd87lR3aq8X1W1N90CSdkBrBp0XGbl5Y1V50lKTcyp50PBzVE
         IzHszCdVlZbLPr4rWNUH99EMNUx5G7Zmc5UKHtVSlOp7oI+oLDCO1gtLJEpIbnOKhLdR
         LcJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745770; x=1797350570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7KdDBr/ad5GXUrQTlZFmBsDPnqDR+ZLk1MZVxs4IPfk=;
        b=Rj25N3su9UgBLl8oCSRTnuQmbtbLdTAJN4I73molvVl9pfeoMS1pmKVoXT4n0uQuSC
         k0UWO+gQwaveaUA5LGcvOCLUjfl/Sf+8C2TF2EcmiqWF+gUaQmbGSrt1aS4Vj/tC4rQo
         ObJfP8FaGL6Xx/61LxLPpzIbDZ0+P2CBUy2SbXnWVkHVwNswmulxJ5AK0vNX+JNJ8Ovm
         sruGqOHVqnmhf2IDekdQzp6Iez9ocJvyDb5iRWWUSWgePWgJK99T5425V5Xeyvt4wlYi
         TGMspcGAwNj3Q0fQLiLxGzaBNcVL7CUDUX/Xf9nJ0XpxPDIUEv/emxdKdYQ7atT67KL6
         pi4Q==
X-Gm-Message-State: AB4q+uGCNWDq1dNpVqGnLT0ZdOFqIS9V3QOc3FYvU8UdIUIu5DiJdxCT
	ImvL4+8tTldVa15n8+1Ljrm9YlOR7/Op2Vs//KCLg+JcYbyhJLnI9Ls7k0jvu05F
X-Gm-Gg: AZFdTZe/U0OlG5j3fvmjYbtAfyS0quik4qFrDJJK/4ghQ5pyVaU8v7CZJc8PjTfYN0u
	IFvGZBlF+wqd9Xs1kCIhLDTdurTSK0AaFWGmcL+J+feyqjhA/keNUUnaS9zmxnRYHEjCNUIaYM9
	5FoJhJleVobQK8f/AJTRvKym2ZQgIQYW2Shi0VoCekm/xIs0bMC1Jl272L/qqhiywTUaRC6W+Ta
	L5uzsWoB2Jq+5YkgKJygSwTiu2JDDkPMcreXeN9pVHPWhW4xKPPPzCe5ijp08inMUnFr+jQrGIv
	riEP46oZQSMnyCK/yUVG5AJtM9yyMwGqchH44lVib2Wp/shae6Kpc13QEUXJ4FTF9QeRPG/rcXi
	Jzcy7zLgSZQaCswpeqU6pY7WSq4liDip51kapcCcftc1Sc37OeYw0pz5FskgQS68RVzHe2kVfgF
	qGnGucnLQD/SQAda2OC16JOUBltjLIkdQUGRr+sJfcO90PP3SK8rg78Z4sCfekjnKV7A0HMyRn9
	Xcu8IRLfDHOn+Bn91jTYMnZFigaymRUFbxJdgPQ85ufY1Hou67fREMa4hvW2f9V9TzzN1lv2x2Z
	RK3pbqdC4RE9CjEuA1uBCglnnLRa9S1QdihOniEsF8faTuBKzOI/EufdcGYZfaQRZSV5cRuKgza
	fbbwgsBlt1qlzmpCygWUVoRj5Tl5SUH7Tv6NN+hoM4Z+gd1LDw25yXsc=
X-Received: by 2002:a05:6102:848c:20b0:7db:dd6:36c3 with SMTP id ada2fe7eead31-7db0dd63867mr4875166137.15.1796745769477;
        Tue, 08 Dec 2026 08:02:49 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae97bd767sm6685515137.10.2026.12.08.08.02.48
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:02:49 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 0/4] Fix CIS handling when disabling a shared CIS
Date: Tue,  8 Dec 2026 11:02:36 -0500
Message-ID: <20261208160240.2562975-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

When both ASEs of a bidirectional CIS are disabled, the server
terminates the CIS as soon as the Source ASE enters Disabling, before
Receiver Stop Ready. On real controllers the client may then see the
CIS disconnect before the Disabling notification, recreate the IO for
the Sink ASE and have it marked as not connecting when the Source ASE
enters Disabling, so on the next Enable no CIS is created and Receiver
Start Ready is sent without one, stalling the stream.

Patch 1 keeps the CIS on the server until Receiver Stop Ready, patch 3
makes the client keep a recreated IO in that case; each comes with a
unit test.

Luiz Augusto von Dentz (4):
  shared/bap: Keep CIS until Receiver Stop Ready as server
  unit/test-bap: Add test for disabling both ASEs of a shared CIS
  shared/bap: Keep recreated IO connecting on Disabling as client
  unit/test-bap: Add test for Enable after CIS loss on Disable

 src/shared/bap.c |  12 ++-
 unit/test-bap.c  | 198 ++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 206 insertions(+), 4 deletions(-)

-- 
2.56.1

