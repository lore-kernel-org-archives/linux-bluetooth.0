Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612267;
	b=DGA/uvKYA9NH0S1AbjKYQCqcA1aL6FW0XsBm1ZJcGvMZO9dcV/0dJ12vbdnM/oD7q6h3
	 Mako61jACAec6C4gKC7+mlfnXvpAB8VpljQAf2kooePWC6lBhmrsWtdZlbFytwp6HaF6r
	 ui07HRYhkBdBVyeqhLtOJ0lrxPEZcseHUJr99UqW4l2MqJE3AQ3tlShLIGNKkQOlRWrSe
	 EiXRkh/VMTR30+1+5vk5T7yKYLeb+6TFuuN+4pjxQEqI+CheHey63hkHw6SOkPn847jBP
	 LHiaKQqsW1adXQ1TaPIiK3GXu5Vz3oWMJgbQBBha80igQpPuGOk+GzfCDQuYLkWlrpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d4SeLuo+w0LlBuDOiS8K0TZmqIN9bBALbCv26PYPwGQ=;
	b=BefiCWs10m01II3h3wqVoIB6j6pwGP2crDKQpiHc8fI9eAP7PK6PSfj+gExcYSHdFPkU
	 CY+SaI5sPcUVYnljLU30UICkhZsisT0o16PRrmmh1pQNMJ0Hl0dcm25vlozldmlBre2TH
	 kr3dF2yNvg7lp3+UAs7LldX4/j1ltls26uFSbi6sf9Aez8IigHgK4uR1qv+K4mcNm/oN1
	 GGXjRqQ/K9cUcGfXQV9GEHW5CPVCfpsrH/OxnjCqnXcVFhV/BOuYS4VzjFc+U+A5M6NYC
	 ih3T17Vc5OpEC0+RHqIcpwr04gCYQTbdUXV0euMtr4YxZpuNWwVprRrWXVihPuhWmnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n04a99Ke;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62104606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 16:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62104606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n04a99Ke
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7db23484485so635152137.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 08:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612266; x=1798217066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4SeLuo+w0LlBuDOiS8K0TZmqIN9bBALbCv26PYPwGQ=;
        b=n04a99KeDyFxMRmqXpoRlyKsUZlmLog78pSBWClMM8ole8V3ssBuwZq3lUDpEm+MYE
         VZmwpBm/yaOee/4jYR/F22zZoTQB7NTbfcXOI6dRCEcZilKtWXDmmPmIsPh9y3MRtwrc
         nTISx4+R4gfg+DJKyjRcouH1AOx+AzJ2dZDaS4/1NuuZMcXA+V7n3DiHsKaZomb3/HT0
         M/2mI6JNiMKZgs1a6u1+5Y7/REbYJxhzd4xn+reAfqwZDl3PtKWuuYgbpTW3rSePcTDP
         w7AAdXY1ioP8BS5TbjzERKo11xHdTf6FbxavI5lViXReHes3ECeABy2OSVI+07G9Sue5
         hKBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612266; x=1798217066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d4SeLuo+w0LlBuDOiS8K0TZmqIN9bBALbCv26PYPwGQ=;
        b=R21mbje1OmXqDTSuX+twdB799/Chd76nvLOSA4/I4syCFFcIUOv6lc66JxJyPr26xB
         vumz4Z82bMjOmBvh5+i9ulNxS6zuVx2oyLWSxRrNjpwcmtnkFWd9BbWYLgWQzu/ChQwj
         Xr2qzw0u3S508bZMpbHglWw0qChMRJ+OH37dP+XbqKolSvlMCVjzIez43mOd6pAUI25T
         Wei2pVD2mCj8b9u7ZLYgMpsTmyE3u43NJgURXE4lyAespG+JXYwwRCfjRkzCI4dH2uyn
         zvVKn3uyMD28z+cAIrRe5ezIvlSgZlTzXHFXnO19C88bFvcWzpmt4wo/N81UBDNgSSOu
         Jhqg==
X-Gm-Message-State: AB4q+uHv4XNFWQXmE7k0c1FhVUWOwmIvqh31exKCNx/YzNnX8kIx1oCl
	Lw51Rnb8Hz2flHLXPVRACO6CTYjY+3nuayxMcSIgSaWTBlpgyWrCRmKkWCbHHYiIb9Y=
X-Gm-Gg: AZFdTZetMMD7LYPUVnw3kUgeo3JId3CnZSI3R9HUe1wE1PGamH8+vFAj8ogb9dAdzmN
	h+UAgdxQq3nYIF6+xPz+FKkyoPnxoLPEXNds79swv6LhX7lmarGFTSm63Fe8gdAS9Ad7+lqIwIZ
	swswTF+Q4Hy1LWB1FfslkAoheX17egieeb6FCa7NCiABqxlSnIeRUlGBliW21trUdio6rdUBji5
	Aa5/DjmR9084BpOuvFobaW3IKR4JblV52KYEsTYDTiVD2HvRafnGmWgA1CCMB0gHm4sgyos6Nbh
	t802tKsoGZtTmJNKy20aB9+r2oKwMsqyrjPgu5XsSMQ/t2s1ZkVv1DtKnd3tqcS0vTieidNZWsC
	4NGKogLPlgfQBlebttWbkoWfKgL+y1wYcbk0UIzYkhWOXF4eSmDOc/PrsJnxhc7AZSJcXvJbLLN
	lqGQ4Qt2TC8av2kPqjiXJRSvHhCp3ibLF5098sRs8I0NltxmC754g3yqHJSvjeKKbe53pdnsx47
	fwcpu74QJU8V3etrGzIw0/iNeNn9Y5+EJvu3qhBfE+5s7deM9PULtZ1nZdeo6R9poOtuZaqbvvC
	sCLpKK90FX+V/J1q41PSGcp3qZNqfNu4O6oOcZ9f+q3aHpkTekL+SxPvlQuBcArpRxHYK8FD7XU
	HcW3Nn+WLQQdb9UUDb++1bz6uC2ZJ6rTid6cfw/Fa8hsOH3ZoyeLajL5MXrGbWjlfzjsbZ8kOIZ
	zh
X-Received: by 2002:a05:6102:f83:b0:7db:6b:d0e5 with SMTP id ada2fe7eead31-7dd7d0f0fa1mr955364137.31.1797612266318;
        Fri, 18 Dec 2026 08:44:26 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd7b1be82csm950769137.1.2026.12.18.08.44.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:44:25 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 0/4] Fix broadcast discovery after unicast playback
Date: Fri, 18 Dec 2026 11:44:12 -0500
Message-ID: <20261218164416.2030520-1-luiz.dentz@gmail.com>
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

Switching a bonded unicast peer to broadcast leaves the receivers
without BIS transports. The Broadcast Audio Announcement arrives in
Service Data, but the device has already resolved its services and
ignores the advertised UUID.

Probe the broadcast service in that case and exercise the transition
with a headband and earbuds, and with two separate earbud pairs. Both
tests failed waiting for the first BIS before the fix and passed with
it. They use autonomous synchronization after disconnecting the ACLs.

This series builds on the stereo LC3 and broadcast receiver tests.

Luiz Augusto von Dentz (4):
  doc/functional-bap: Document switching from CIS to BIS
  device: Probe broadcast announcements after service resolution
  test: functional: add unicast to broadcast transitions
  doc/test-functional: List the audio sharing tests

 client/scripts/bap-share-broadcast.bt |  23 ++++++
 client/scripts/bap-share-headband.bt  |  14 ++++
 client/scripts/bap-share-source.bt    |  15 ++++
 doc/functional-bap.rst                |  37 +++++++++
 doc/test-functional.rst               |   2 +
 src/device.c                          |  18 ++--
 test/functional/test_bap.py           | 113 ++++++++++++++++++++++++--
 7 files changed, 211 insertions(+), 11 deletions(-)
 create mode 100644 client/scripts/bap-share-broadcast.bt
 create mode 100644 client/scripts/bap-share-headband.bt
 create mode 100644 client/scripts/bap-share-source.bt

-- 
2.56.1

