Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809930;
	b=EBoiDqB3SWc0Sf3b7ZXhmN68FOXR7JwXOIFmyo69Ehh8pZtjpVp1e/FrCfs8CvGt5hw2
	 sZGJMTcLYYfqiMHoeG6h0aUWeh9+2e/+5nK0StiRV6Veu6zrlChYcTC+7E84jVuOcNBx/
	 19RRSLUdq/qpb4l+2QigOlZdEXKze5sUm2Dapfb59F8K1qdDgRLrJmgI6z3bUhsTdDQUj
	 rVBXysfOqHuBmdgiUIsb/U7Q5UDUSI6mhQHqpZIA0i0UFXdDmUvWfh48Z4nEHy71gWa4/
	 atyC71nldf9ILJG3k19s5Al8HhvYQ2OUB7M674F7CLrmlxbE8SVlTH9kIaDITrmpn2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5wKxtEatOuhRaRvT0BZiYIMTy+8VoLU+uSt/u6LVDeE=;
	b=ZpOYrEpNIrzJtrfO/W98UGvlYK0VGKOM0BxMkQNwKAAM9W+uUxcZWITN3zjs/oCLc34H
	 uYopNu9N0WxREft/dCbR/ACZRr18wOoMCZB1EMdzJYm+NIFEZ6DxcIi2Wa1pefte5rGuK
	 EewUIhxUeZXNTU4gFvvzLi5Caljk90FuWEWJLdYDomqXVAjTKXkzj+06fzdXPBx+mRKUt
	 uE3JLw9WRAYk9mLUQsHZL/zZ/hooCskB3JlWyxXMnnLnAnMXin+w/nBeivVYfGclobmRy
	 IGDh80tDCS+PFfKQ78BWkp20X6GuwPR6JD+ahf9hz9tR+5tCpo/nBXDc4Qj06Ks0jeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMCjtFiL;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6758606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 13:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6758606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMCjtFiL
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so4579978f8f.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 01 Jan 2027 05:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798809928; x=1799414728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5wKxtEatOuhRaRvT0BZiYIMTy+8VoLU+uSt/u6LVDeE=;
        b=UMCjtFiLwR2Pb+E/mzvkJ4zV+afdlaBgw2487wzlz+ekrcdSlxg21sXmQC40BzWsvi
         jdysfCtOvQAIe7GoAenZDTI82MxFMGZPXtwu+evXwwFmDljh60CqHObRoGQVEpet9/0Y
         Tt6jnOGzkqzxYY9ATt+heMZF8fEF18MrNk+FkbGWuVKX1lCTzlbhXYBfosFK5G2q6Q/j
         95lj+gqQJCqIC80ozEYHOntiNkHPFRLt67gcjlRULiyb1LWbL5ZGO0Sglrla0bQnZc78
         g/q4vi6rRh2uEubBkOucMhVv9occJ/NZJiabtEkISubpS2D1cNZ9E+WB78/N955lssXB
         wmQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798809928; x=1799414728;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5wKxtEatOuhRaRvT0BZiYIMTy+8VoLU+uSt/u6LVDeE=;
        b=o08DcrnY3ZGtiwjIv7h5ALqZf+MjCqgoX0oxBFBlitBDobg3YyvFF1VrE/bwa5hucO
         J9RseLRcRXfk6L8/sbEh6r+WLq0iYpXwRs9LnFKZAXRZ3O6oBRWuUxkvAgz0wG/lo93L
         MtJj6A1ADcdmdiDXnjfnC3POwBLx509dvw0/oP1nEmntrailE2V5SI4Gs3mIhm9rThte
         J9XLNRx5MkVKKfbxtWXUZ22AtkbAPn+vWaoDYb6wIw+vYJv9VidiD/qy7bCo9p9+zZjl
         Jyc2NOcFzEz35vNIU62KF4RWXUpCAx7JjdI66yrsLbeVFo6rFAzV1yAA83BbBgHp9/DK
         WwLw==
X-Gm-Message-State: AB4q+uHa22jmLIzs++ymzgNUmBy9BUxrdgC22dbx94DDGbrDzNFnfd8e
	q99gR1Vt1S8xtmR1t2MWJqbzwoCtOXlhX0scr6g+kXENRPxaeyATdqpXSCpHBQ==
X-Gm-Gg: AZFdTZecE50jCuzK2BuYC6eSJyFz4974T2Xl/hr3FCwsHW/8Tg3M9q2t7JmGJQZ0gCk
	HajXBbKq6qVLaHOiz7yAI6W6jaLFl45fsc4uTDAj6Edio5qwV7l+canyp+PnMQwbyQVEhHi3grC
	3vAX5bjhkgSu4168XH/np6FvP2xBID/Uj1DFyReQeRcEgt0jrZqKvgPq3l4pxeV2MlVoXnHo4MP
	FMMQWRDjZ0b3kNETmuR6reooV4ZmncnftmWpowe5ftcFpJtd5+4N0L14tI3282DOZ7ne1GvDwvD
	+So/rRQFIOJvRGeaj2nOVm8UDQCJDUQnhd9Dyjcf4XD/LEaL5Xa8RL1+zgIcLb9BaeQOozU+rtS
	WmUQ+OZ9XMb6KXfJkDK28DsasVlVUYf6XyZlfgJPickdeSUwncZGy1MF3glRGlx/taX+A3Y0FKU
	DsUPDS6JOqcjlq2FvUAwNzD1ol3YxWibNJqI8raMTtO0OBGwoDtOhCYvz4WwV5RHJtJw0qRqTl4
	rUAN3LFSeDUqmiZTE/b+3geQNnINlb5teVn/71WCtA7o+Rgy48X6VG8fplsJrF7gdRgzZ+ofN3z
	7chZY/a4vFIdznnGLQxp6IYArojGiCU71C4Nl9t+w0z5faiG5luHEuUk9eWiKtyS4BI+0ilmRvl
	hAII7iDJS4lvRt7Equmw9bA==
X-Received: by 2002:a05:6000:1868:b0:49f:eb4b:faa3 with SMTP id ffacd0b85a97d-4effe8ba48fmr52037904f8f.9.1798809928102;
        Fri, 01 Jan 2027 05:25:28 -0800 (PST)
Received: from ideapad-amd-linux ([178.99.251.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm59104780f8f.55.2027.01.01.05.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:25:27 -0800 (PST)
From: Jacopo Labardi <jacopolabardi@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH bluetooth-next v2 0/2] Bluetooth: eSCO retry exhaustion and optional 12 ms setup
Date: Fri,  1 Jan 2027 14:23:38 +0100
Message-ID: <20270101132340.340272-1-jacopolabardi@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Hi,

The v1 RFC assumed the exhaustion fix had already been applied.
That made it fail to apply on its own in CI. This revision groups
both changes on bluetooth-next so they can be tested in order.
There are no functional changes since v1.

Patch 1 fixes a timeout with standard settings and can be taken
independently. It is the bluetooth-next counterpart of the fix
already sent for bluetooth. Please take it only once.

Patch 2 asks for feedback on an opt-in SOL_SCO preference. Should
userspace be able to request this initial setup, and is SOL_SCO
the right place? The ordinary fallback table stays available.

I reran the virtual controller tests on the existing test images.
All 79 cases passed with patch 1 and all 112 with both patches.
The physical measurements in patch 2 refer to the earlier prototype.

v1 fix:
https://lore.kernel.org/linux-bluetooth/20261231094322.145804-1-jacopolabardi@gmail.com/
v1 RFC:
https://lore.kernel.org/linux-bluetooth/20261231094340.146050-1-jacopolabardi@gmail.com/

Thanks,
Jacopo

Jacopo Labardi (2):
  Bluetooth: hci_conn: Stop retrying exhausted eSCO settings
  Bluetooth: SCO: Allow a 12 ms first attempt for transparent eSCO

 include/net/bluetooth/hci_core.h |  3 ++-
 include/net/bluetooth/sco.h      |  5 ++++
 net/bluetooth/hci_conn.c         | 46 ++++++++++++++++++++++++++++----
 net/bluetooth/sco.c              | 39 ++++++++++++++++++++++++++-
 4 files changed, 86 insertions(+), 7 deletions(-)


base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
