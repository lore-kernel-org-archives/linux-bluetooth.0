Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.69.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938522;
	b=V7lhTljaYgbbNGDDgHBphOXUsZJLK2M6UOOc3CaaNzsLo4B7xusOJMXsPqWJ6+bjN2OL
	 E6U5nVbmlXNr9vMun4ZJjsaTutON/xYW6PriNapilzEsQIwypbhk26KMf6CWh6MCbOXm9
	 krJ2/IdIM0tLnAR4SLScAEDMZSRJImghZXi+sDjufmwCuhKf/Bgskp7RNUCh6ZfhuNUSP
	 Plr5zGP78mpcvxAA6EBKO8n4hJBVD8PMMaRlh0Z2GQf5/G9OpG07gyneTy9cnJ8OYBsBX
	 68c1oWz+nEWAaYxug/B7BXzqmDk/mNWZtKbWJAaFzND1uGPNMqKmD0hoqh8hsanECZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938522;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Date:Message-ID:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=lK2oehvHSoYBIctYZKiveSWY5zU3nvmmQ4Q58mKjs4g=;
	b=iGxhBPvyC2kzDcxctwQgjoZf74zRvgX+sXQvfKw9rnTO/zm5NuUhrY9ypOyEIGvZzY61
	 TgERdbgW6WNYDxG0NXSYUTF5FTT1vj8/uf3e8CjH8yQPgh8GiYeiMR87w2jPzDltz35o6
	 sGh1YnHNDHsDrexcG2EtG6r9l0i0rRZKQhOd8cwL5r+fpaqZHE0Zh7ngFiKyxQN0m7b/q
	 xpom787Epq2LQNWidMtT3zc5A2DQxJwoP4M87U5DIOt9lts0J/e2aor2PvuyInt0BDcDN
	 q85CdAHxAt6D3OHm9bFBEKS72MH5dq295ezmoEQrIR0m50ouia1GwlMOKM8NVj2BQeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=y4PF8UrB;
	arc=none smtp.remote-ip=57.103.69.146
Received: from outbound.mr.icloud.com (mr-2004l-snip4-5.eps.apple.com [57.103.69.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9F1606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E9F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=y4PF8UrB
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-20-percent-0 (Postfix) with ESMTPS id 439921800DA2
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:35:19 +0000 (UTC)
X-ICL-RepId: 01a261e1-d500-7f60-88f3-e0cd82222c29
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1796938520; x=1828474520; bh=lK2oehvHSoYBIctYZKiveSWY5zU3nvmmQ4Q58mKjs4g=; h=From:To:Date:Message-ID:Subject:Content-Type:MIME-Version:x-icloud-hme; b=y4PF8UrB7CyTHvJatboBbaofAlbMYDj7spF7xCqx0vW/iErexKmz5JQj35XzWueofjvGwvx0pqfqVM4Kz/0TJlSYU7Su4qbIgUSuBqdFEv+bmdMIL8QyMxyB5iqWF+qJ/xQIh5kWsGcaFlRxWzU4B2XEm7mEfcTixGzptz54fLjXPAWQU12dwC6B5j05kJrD1UerK/lkSaXgLTGj97lOjWOXBVipHex0P4mqjbnAG5O7k5eDaK4FZ/AfKL0WpX2PaBhHdNfEO7JMUH/Kau59gd9CNI+ah16e1OnbbwrBcsd4QuFIakITzVts1VSe26cVByDh2siyMpxVHuzlVgLJTw==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-20-percent-0 (Postfix) with ESMTPSA id E323618003BE
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:35:18 +0000 (UTC)
From: Txema =?utf-8?q?Le=C3=B3n?= <soy@txemaleon.com>
To: linux-bluetooth@vger.kernel.org
Date: Thu, 10 Dec 2026 22:26:09 +0100
Message-ID:
 <179693796998.103668.8190438110822071053.bluez-2994-v2@txemaleon.com>
In-Reply-To: <179674800936.182670.2319384010175244351@txemaleon.com>
References: <179674800936.182670.2319384010175244351@txemaleon.com>
Subject: [PATCH BlueZ v2 0/2] Preserve AVRCP across A2DP role changes
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: MPKIXY5Z5kbyzcp9mlJsfC-WKVOsrDGv
X-Authority-Info-Out: v=2.4 cv=dakVTnXe c=1 sm=1 tr=0 ts=6b1b1b18
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=EmTZQha9bAnfYDchpHGQ:22 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8
 a=fOpsOVdv6uBZmvolxZkA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: MPKIXY5Z5kbyzcp9mlJsfC-WKVOsrDGv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4NiBTYWx0ZWRfX6764EugJXyWg
 zr8wWMY5poWX7usnrxkVeS4+x2d8xbxFiwuq6soxSfPMgqwEaScaM93wt/V2XPsCFApjEhXNBJ0
 D1DPsMVTTWb4r5pgw49nDxQLT+eEN+9PESKlmjEwZq1CDBF6W8uj35ozkzBmN7/vmqG1U5myA6g
 KZlL0ETEDqWaw4wzwbPwODkExti9NoG+lQ6QfRcEUCMNTWKW9UwXeTw3k6Qq1RTmq5Rit6L3KnQ
 4OrZRPNmX7B/vWIXS4Ow+xXqQsxzrndmRULKXosRUM/gcgiQQkwuNOVEu/0o/t05QOnY+Q+kj5m
 lhiE+g9yi7tSdVvJggsWuxabpNeQ1M+tNpR/n9UCNlQ1APN5wjHkYYo06tJ9D8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4NiBTYWx0ZWRfX9u+5bMxKRYwq
 nekHe2GDhiIxVjgqSXQy0UylCy5EHxvgdoQZoGqfL1lzF+zIJnk3QHd9dMsGGoM5gyPJd7P7oU9
 ovOsjzIEX8lmMARGarpAGGXJuw3WjXE=
X-JNJ: AAAAAAAB8mrxzuZpi6OJXh/kPMIpji3DKT0/jGtLaxAcGIbSlY0Ep7dzjjkrUr+1YetfT5
 jrqztMSvGaUdksAogkvkjYM0LDo3BIuY4FXDfABdLKC/S1jENEsIbGFd0jomeSNUAN5u22
 H/GFrBBVjtRSDdcSKmVBbapqf1pBoNaXUvldb1Is5/TeFMCuRNQGtbyL3yFpYjkgkj2Sdo
 Ckp2GjjA/VpO1fYL72+Rj5+Zb0Udi24t8GVvRmzIg+PdrOeA48Gzj9jtL+99D2JQlRuAqg
 tHlzu2cZMvokkiYiJMa2K5QVyz9X+Xxee91Qf/L6dmaRmIfhWr9nigEhe2mx37PSSxtdpv
 +8hauAfmo83fAP0BC5nzRGEdTNZqsbMZC9UE8MJXrXlm3hhYtecYQl7Jf74JliCqo99uon
 cW9E1ITwYi1hiSZ32bLYEiQGOGT+sbMbT8JUKa54DC9iE9lKZhXg9PKYWoo7O+AXs4zkaX
 /0EUu4hArdMMA+zxb4gfE0yWMBrAmt/oXMGvdv+sP52QCdU9TPmcXU7+Ius+jZkdH996zO
 giPPZlGCcWAjSGJyoljvxnoj6s27wIVW6/Ic+j72fKnr1a524xFbQZm+CYxsfhFtXOPZtU
 nTH5P/HelHfYOPdN0JtHPcdsPfNsTu8OhiFdKf7F8/1qDdEwIdtm4HEyV0bvI62QXM3Wt9
 Cnlzsmd1s3Z03G/S1Ti0KKzt6NXMfzJFCjTAVSdqCb6jCZ5aEPQjJ+FxFIS3RkqPVR5E2L
 +jzCETfSAQl6Y30qFwkrs3bhtx9K4EFQfR4m+jda/oAgpEbMTIS/Oee46DB6unTfFr0yip
 J7X1PU+xbgLRmnTG7d/Y+J3kie9QqJkMrNn0n0qw1asVpSb9OBlVWJJOQY9oig9kw8P5Io
 9Ereb0vKwfSApXeqOVa7TpTw5XYM4va1LXLgYipM3HtDjNnBMQgISEVfgsE1DCYyhreqCx
 Hf9Y3+EVxdRMh/+7mW5eapFpO7KZBiRW740NUERcX/Z37TzzwoXxSBw7y8m0P+w6YFDwbF
 7PEAcAegrYUSgxKRF9oh5qlKTkxtr4fuPBzsRBQQ6omN3r23L9kiFHrZR2TlS65qhaPEXo
 CvWPh4ila0GLngCvmepqUfuOW3fyG6XXzy4POFsAOhFtsHhDdSCVz15Ox58S1XfT+KVHrw
 rPK683IhKhV8PxirBETACxNxy/41bj4P2ROv8uYNcLWSA=

This series addresses loss of AVRCP volume control while the other A2DP
role remains usable. Issue: https://github.com/bluez/bluez/issues/2994

Joshua Krusell's patch fixes the original playback case in our virtual
test: after the reverse role failed, a volume write reached the peer;
disconnecting the last sink closed AVRCP. Thanks, Joshua.
https://patchwork.kernel.org/series/1238162/

Two further cases differed in side-by-side VM tests:

* Target-only AVRCP peer: disconnect the established A2DP sink while
  the source is connecting, then reject the source connection.
* Controller-only AVRCP peer: disconnect the established A2DP source
  while the sink is connecting, then reject the sink connection.

With Joshua's patch, after rejection MediaControl1.Connected remained
true with no MediaTransport1 in both cases. With v2, the transport
was gone and MediaControl1.Connected was false in both. The alternative
patch was tested on virtual peers. The hardware results below are for v2.

On a physical Bose QC35, the reverse a2dp-source connection failed
with -EIO while a2dp-sink stayed connected. AVRCP remained usable:
the desktop volume keys changed the active transport from 127 to 121
and back to 127. Disconnecting the remaining sink closed AVRCP once.
Reconnecting restored playback routing and the same volume test passed.

Changes since v1:
- Let a pending AVRCP ConnectProfile finish before releasing the shared
  session. Recheck both A2DP roles before closing, including when a
  handover fails or audio returns.
- Complete an interrupted AVRCP role according to its actual service
  state when AVCTP is lost during service discovery. This case was
  reproduced in process with simulated I/O.

The combined series passed 11 functional VM cases and make check
(37/37 test programs) on base 96e805a6b6bb.
