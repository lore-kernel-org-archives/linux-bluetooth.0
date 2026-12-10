Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863317;
	b=imn/lFXF4wDaUhWbMpGkW4lNM9d/hS9RL5yfOp7mo2CQCGoOvvEC+CIRFX5ks6Cw7rjd
	 7+MNqlGeCOURyz+LyP+HPMbDoPSAr9Rb04OTcUAaoUfqQoqF3zSWGsmBWZ7kmC8S5oKHe
	 0Ymen3QWptJQiNoo7q1+MI5diPjPI1UO+K4Pt50blCS3xuPNV9K/U2LyuRdQ7Fj8e/DuY
	 F0eBIis7XWYYXjJqWIEkGCJL1Jip+RyPlcFqnOoINZQp19dAK0ZTuZhqlB6TeffO3/U/c
	 LAtG1WqRBWhjS+estZwIlLTmZxA5r6eUrQWARl/Xf0za4we979KtlUpWBhrRDtOgo7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:To:Cc:Subject:
	 In-Reply-To:References;
	bh=qDh1MbbxfKmwkFQZb+rZ6M3BAAIytGjzRnZ2x+Ybtp8=;
	b=KRQK2POsYfuXaoTVvjCJfFXPB7aumBOK8otnAa/DBcAPdHo8zJQ0i6BIDrqdpSOFDxSX
	 LeKOrnfJmWnK2kOrDnXB8TSG598FdJ7qTzsZkKukdGFcHEoFt7nuOqK35vv4BHr4e8tdL
	 VnJz+U7Vc0wUDfrsYgrK4yloGpxKDunY4h5AtC3aEysjz1OyViCsB93RL0PYiF3ete4i/
	 aKZrZ18GUVk4k6lVCpkG40OBLaFm5cmF4J7cMC5Vv03j3wS/Cyv9O86uDR4nq3svNnQCr
	 +dfcWGNHz4RahjTN5l2g9+j7HsGRG7dUp0/ZjiiAd+qV9rJ6tdR34udW/x02XWZqcgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=podgorny.cz;
	spf=pass smtp.mailfrom=podgorny.cz;
	dkim=pass header.d=podgorny.cz header.i=@podgorny.cz header.a=rsa-sha256 header.s=szn1 header.b=B6UAKRhv;
	arc=none smtp.remote-ip=77.75.76.89
Received: from mxb.seznam.cz (mxb.seznam.cz [77.75.76.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20861606A31A;
	Thu, 10 Dec 2026 00:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20861606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=podgorny.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=podgorny.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=podgorny.cz header.i=@podgorny.cz header.a=rsa-sha256 header.s=szn1 header.b=B6UAKRhv
Received: from email.seznam.cz
	by smtpc-mxb-5cfd576d54-tdsfj
	(smtpc-mxb-5cfd576d54-tdsfj [2a02:598:96:8a00::1200:50f])
	id 5d527e3aeb68d32358dd6472;
	Thu, 10 Dec 2026 01:41:30 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=podgorny.cz; s=szn1;
	t=1796863290; bh=qDh1MbbxfKmwkFQZb+rZ6M3BAAIytGjzRnZ2x+Ybtp8=;
	h=From:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:Subject;
	b=B6UAKRhv2dDgy5c74K8V34OuayG7lZN4B4Q7yIS3DyorchwSie+OcXsZ64HQJRkgC
	 ATA5seCqGg19lwy2Pogjwks8/xaS8gAYUPnGqVeU9pEP46WxIh4eIjhPIl5J9IlzXd
	 lNnlwNu0Gr2bqcKA8VBTMg2CARXRKbZIlsyhtIQFtNQM33R40R30osfmZS6K8vBgSo
	 fllNIW6HLH9SLvPwixs/tGbsneiZFHDi06ByN2fL9c4CO+/qB7O0rrMHyxrgfYzJW6
	 32esZ8W7Kvq8Fkl8olLmVbsGUfIow7hJFT6cQFFfUu/4fs5fVR12hAiHHfRCqJis+T
	 beVq0yNHKdgGA==
Received: from [192.168.31.71] ([2a01:9422:904:1ee:e65e:37ff:feee:e29c])
	by smtpd-relay-7ff86578d5-xgmqs (szn-email-smtpd/2.1.7) with ESMTPA
	id 21642b7f-93f1-4ee0-ab51-995a422ffedd;
	Thu, 10 Dec 2026 01:41:20 +0100
From: Radek Podgorny <radek@podgorny.cz>
Date: Thu, 10 Dec 2026 01:41:19 +0100
Message-ID: <179686327919.3058464.17277701523366748637@podgorny.cz>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, Johan Hedberg <johan.hedberg@intel.com>, Jakub Pawlowski <jpawlowski@google.com>, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, Radek Podgorny <radek@podgorny.cz>
Subject: Re: [PATCH v5 0/4] Bluetooth: find an RPA peer's connection parameters by its identity
In-Reply-To: <20261126-for-upstream-le-conn-params-rpa-v5-0-b7f015a35023@podgorny.cz>
References: <20261126-for-upstream-le-conn-params-rpa-v5-0-b7f015a35023@podgorny.cz>

Hi Luiz,

Please drop this series. I'd like to go back to something much smaller.

Moving the RPA resolution into the shared lookups, as you suggested,
was the right idea, but every step of it touched another path (mgmt
commands given an RPA, connects to an RPA, pairing cancel), and each
fix turned up the next problem. I'm not experienced enough in this code
to take that refactoring to a state I'd be confident in, and v5 grew
far past the bug I set out to fix.

So I went back to the basics. The regression from 4914c4998961 is
that hci_le_create_conn_sync() looks the parameters up by conn->dst,
which can still be the peer's RPA there, while the parameters are
stored under its identity. As far as I can tell, it is the only params
lookup that can see an unresolved conn->dst; the others run after
le_conn_complete_evt() has moved it to the identity. The next revision
is a single patch: v1, resolving the RPA in hci_le_create_conn_sync()
only, with the identity now copied out of the IRK under
rcu_read_lock().

I tested it on my van on 7.3.8: the RPA peer's LE Create Connection
now asks for the 7.5 ms / 10 s it has stored, also after its RPA
rotates, where stock 7.3.8 asked for 30-50 ms / 420 ms.

Making hci_conn_params_lookup() resolve RPAs for every caller is still
worth doing, but it is a separate change, and I'd rather leave it to
someone who knows this code better than I do.

I'll send the single patch as v6 shortly.

Thanks for your patience with this,
Radek
